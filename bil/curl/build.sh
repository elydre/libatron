install_path=$(realpath tmpinstall)
rm -Rf "$install_path" tiny-curl-8.4.0

tar -xf $LIBATRON_DL_PATH/tiny-curl-8.4.0.tar.gz

cat << EOF > link.ld
STARTUP($PROFAN_PATH/out/make/entry_elf.o)
ENTRY(_start)

SECTIONS {
    . = 0xC0000000;

    .text : {
        *(.text)
        *(.text.*)
    }

    .rodata : {
        *(.rodata)
        *(.rodata.*)
    }

    .data : {
        *(.data)
        *(.data.*)
    }

    .bss : {
        *(.bss)
        *(.bss.*)
    }
}
EOF

cat << EOF > mycc
#!/bin/bash

set -- -nostdlib \$(echo "\$@" | sed 's/-Wl,libcurl.so.4/libcurl.so/g')

if [[ "\$@" == *" -shared "* ]] || [[ "\$@" == *" -c "* ]]; then
    gcc "\$@"
else
    gcc -Wl,-rpath $PROFAN_PATH/out/zlibs -Wl,-T $(realpath link.ld) "\$@"
fi
EOF

chmod +x mycc

export CC=$(realpath "mycc")
export CFLAGS="-m32 -Wno-discarded-qualifiers -ffreestanding -fno-exceptions -nostdinc -fno-stack-protector -D__profanOS__ -DOPENSSL_API_COMPAT=10101"
export CPPFLAGS="-I $PROFAN_PATH/include/zlibs -I $PROFAN_PATH/include/addons"
export LDFLAGS="-nostdlib -L$PROFAN_PATH/out/zlibs -lc"

cd tiny-curl-8.4.0

./configure --with-openssl \
            --with-libssh2 \
            --disable-ipv6 \
            --disable-socketpair \
            --disable-pthreads \
            --disable-threaded-resolver \
            --prefix=$install_path \
            --host=i686-linux-gnu \
            --build=x86_64-linux-gnu \
            --with-ca-bundle=/zada/common/cacert.pem \
            CC="$CC" \
            CFLAGS="$CFLAGS" \
            CPPFLAGS="$CPPFLAGS" \
            LDFLAGS="$LDFLAGS"

sed -i 's/#define HAVE_SCHED_YIELD 1/#undef HAVE_SCHED_YIELD/g' lib/curl_config.h

make -j$(nproc)
make install

cd $install_path

cp lib/libcurl.so $LIBATRON_OUT_PATH
cp lib/libcurl.a  $LIBATRON_OUT_PATH
cp bin/curl       $LIBATRON_OUT_PATH/curl.elf

cd include/curl

tar --mtime='UTC 2026-01-01' --sort=name --owner=0 --group=0 --numeric-owner -czf $LIBATRON_OUT_PATH/libcurl_headers.tar.gz *.h

cd ../../..

rm -rf tiny-curl-8.4.0 $install_path
rm link.ld mycc
