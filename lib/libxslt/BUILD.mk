
# Documentation from https://gitlab.gnome.org/GNOME/libxslt
LIBXSLT_SRC := https://download.gnome.org/sources/libxslt/1.1/libxslt-1.1.45.tar.xz

LIBXSLT_CONFIG_ARGS = --enable-static --disable-shared\
    --with-debug=no --with-debugger=no --with-profiler=no\
    --with-crypto=no --with-python=no\
    --without-pic\
    --sysconfdir=$$(COSMOS)/etc --datarootdir=$$(COSMOS)/share\
    --prefix=$$(COSMOS) CFLAGS="-Os"

$(eval $(call SPECIFY_DEPS,lib/libxslt,lib/libxml2))
$(eval $(call DOWNLOAD_SOURCE,lib/libxslt,$(LIBXSLT_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/libxslt,$(LIBXSLT_CONFIG_ARGS),$(LIBXSLT_CONFIG_ARGS)))

o/lib/libxslt/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
