tempinstall=$(realpath tmpinstall)
rm -Rf libssh2-1.11.1 "$tempinstall"
mkdir -p $tempinstall

tar -xf $LIBATRON_DL_PATH/libssh2-1.11.1.tar.gz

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

set -- -nostdlib \$(echo "\$@" | sed 's/-Wl,libssh2.so.1/libssh2.so/g')

# if -shared, -c, or -E is passed
if [[ "\$@" == *" -shared "* ]] || [[ "\$@" == *" -c "* ]] || [[ "\$@" == *" -E "* ]]; then
    gcc "\$@"
else
    gcc -Wl,-T $PWD/link.ld "\$@" 
fi
EOF

chmod +x mycc

export AR=ar

export CC=$(realpath mycc)
export CFLAGS="-m32 -march=i686 -ffreestanding -nostdlib -nostdinc -fno-stack-protector -fno-exceptions -I $PROFAN_PATH/include/zlibs -I $PROFAN_PATH/include/addons -D__profanOS__ -D_3DS"
export CPPFLAGS="--sysroot=useless -I $PROFAN_PATH/include/zlibs -I $PROFAN_PATH/include/addons"

export LDFLAGS="-m32 -nostdlib -L$PROFAN_PATH/out/zlibs -lc"

SRC_PATH=$(realpath libssh2-1.11.1)

mkdir -p $SRC_PATH/build
cd $SRC_PATH/build

$SRC_PATH/configure \
    --prefix=$tempinstall \
    --host=i686-linux-gnu \
    --build=x86_64-linux-gnu \
    CC="$CC" \
    CFLAGS="$CFLAGS" \
    LDFLAGS="$LDFLAGS" \
    CPPFLAGS="$CPPFLAGS"

# Compilation
make -j$(nproc)

make install

cd $tempinstall

cp lib/libssh2.so              $PROFAN_PATH/out/zlibs
cp include/libssh2_publickey.h $PROFAN_PATH/include/addons
cp include/libssh2_sftp.h      $PROFAN_PATH/include/addons
cp include/libssh2.h           $PROFAN_PATH/include/addons

cp lib/libssh2.so $LIBATRON_OUT_PATH
cp lib/libssh2.a  $LIBATRON_OUT_PATH

cd include/

tar --mtime='UTC 2026-01-01' --sort=name --owner=0 --group=0 --numeric-owner -czf $LIBATRON_OUT_PATH/libssh2_headers.tar.gz *.h

cd ../..

rm -rf libssh2-1.11.1 $tempinstall
rm mycc link.ld
