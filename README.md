# libatron

This repo contains a collection of ports for [profanOS](https://github.com/elydre/profanOS),
automatically compiled every month. All ports are listed in [this json](https://elydre.github.io/profan/addons.json) for script usage.

| Name           | Description              | Version     | source | License |
|----------------|--------------------------|-------------|--------|---------|
| **aledlang**   | Aled esolang             | *sync*      | [here](https://github.com/elydre/aledlang) | GPL-3.0 |
| **binutils**   | GNU binutils             | 2.44        | [here](https://sourceware.org/binutils/) | GPL-3.0 |
| **dash**       | Dash posix shell         | 0.5.11.5    | [here](https://git.kernel.org/pub/scm/utils/dash/dash.git/tag/?h=v0.5.11.5) | GPL-2.0 |
| **doom**       | Doom game engine         | Generic 0.1 | [here](https://github.com/ozkl/doomgeneric) | GPL-2.0 |
| **fortune**    | Fortune cookie generator | -           | [local](cmd/fortune.c) | GPL-3.0 |
| **elvis**      | powerful VI clone        | 2.2_1       | [here](https://github.com/mbert/elvis) | Clarified Artistic |
| **es**         | extensible shell         | 0.9.2       | [here](https://github.com/wryun/es-shell) | public domain |
| **gcc**        | GNU Compiler Collection  | 11.2.0      | [here](https://gcc.gnu.org/) | GPL-2.0 |
| **halfix**     | x86 emulator             | jan 2021    | [here](https://github.com/nepx/halfix) | GPL-3.0 |
| **limine**     | modern bootloader        | 8 *sync*    | [here](https://github.com/limine-bootloader/limine) | BSD-2-Clause |
| **lite**       | lightweight text editor  | -           | [here](https://github.com/rxi/lite) | MIT |
| **lua**        | Lua interpreter          | 5.4.6       | [here](https://github.com/lua/lua) | MIT |
| **make**       | GNU make                 | 4.4         | [here](https://www.gnu.org/software/make/) | GPL-3.0 |
| **mkisofs**    | ISO creator              | 1.11-2      | [here](https://sources.debian.org/src/mkisofs/1.11-2) | GPL-2.0 |
| **nasm**       | Netwide Assembler        | 2.16.03     | [here](https://www.nasm.us/) | BSD-2-Clause |
| **perl**       | Perl interpreter         | 5.40.0      | [here](https://www.perl.org/) | Artistic-2.0 |
| **python**     | Python interpreter       | 3.11.11     | [here](https://www.python.org/) | PSF-2.0 |
| **sed**        | BSD sed implementation   | -           | [here](https://github.com/openbsd/src/tree/master/usr.bin/sed) | as-is |
| **tiny-curl**  | tiny curl implementation | 8.4.0       | [here](https://curl.se/tiny) | as-is |
| **unzip**      | InfoZIP unzip utility    | 6.0         | [here](https://infozip.sourceforge.net/UnZip.html) | unzip |
| -              | -                        | -           | - | - |
| **libarchive** | bsd archive library      | 3.7.7       | [here](https://github.com/libarchive/libarchive) | various |
| **libcjson**   | JSON parser              | 1.7.17      | [here](https://github.com/DaveGamble/cJSON) | MIT |
| **libjpeg**    | TurboJPEG library        | jpeg 10     | [here](https://github.com/libjpeg-turbo/ijg) | IJG |
| **libpng**     | PNG image library        | 1.6.47      | [here](https://github.com/pnggroup/libpng) | libpng |
| **libschrift** | Font rendering library   | 0.10.2      | [here](https://github.com/tomolt/libschrift) | ISC |
| **libSDL2**    | Simple Directmedia Layer | 2           | [here](https://github.com/libsdl-org/SDL/tree/SDL2) | as-is |
| **libssh2**    | SSH2 client library      | 1.11.1      | [here](https://libssh2.org/) | as-is |
| **libxml2**    | XML parsing library      | 2.15.2      | [here](https://gitlab.gnome.org/GNOME/libxml2) | libxml2 |
| **openlibm**   | Math library             | 0.8.2       | [here](https://github.com/JuliaMath/openlibm) | MIT |
| **openssl**    | TLS/SSL library          | 3.6.2       | [here](https://github.com/openssl/openssl) | Apache-2.0 |
| **zlib**       | Compression library      | 1.3.1.1     | [here](https://github.com/openbsd/src/tree/master/lib/libz) | BSD |

## Build

To compile libatron on your own machine, install the following packages and run `make`.

```
sudo apt update
sudo apt install -y gcc-11 make python3 binutils-i686-linux-gnu bison flex

make
```

## Licences

I'm not the author of these commands and libraries, I just made them work on profanOS...
Each packaged project is distributed under its own license, see the `_LICENCES/` directory for
details, Original authors retain all rights to their respective software.

The build system can be considered as-is.
