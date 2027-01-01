
XZ_SRC := https://github.com/tukaani-project/xz/releases/download/v5.8.5/xz-5.8.5.tar.gz

$(eval $(call DOWNLOAD_SOURCE,compress/xz,$(XZ_SRC)))

XZ_CONFIG_ARGS =  --prefix=$$(COSMOS)\
    --enable-shared=no --enable-static=yes\
    --disable-nls --disable-rpath\
    --without-pic --with-gnu-ld\
    --enable-sandbox=no\
    --sysconfdir=$$(COSMOS) --datarootdir=$$(COSMOS)/share\
    CFLAGS="-Os -std=gnu99" CPPFLAGS="-D_COSMO_SOURCE"

# Cosmopolitan AArch64 pthreads crash under the available QEMU runtime.
XZ_AARCH64_CONFIG_ARGS = $(XZ_CONFIG_ARGS) --enable-threads=no

$(eval $(call AUTOTOOLS_BUILD,compress/xz,$(XZ_CONFIG_ARGS),$(XZ_AARCH64_CONFIG_ARGS)))

o/compress/xz/built.fat: BINS = xz
