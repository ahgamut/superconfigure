
# Documentation from https://gitlab.gnome.org/GNOME/libxml2
LIBXML2_SRC := https://download.gnome.org/sources/libxml2/2.15/libxml2-2.15.4.tar.xz

LIBXML2_CONFIG_ARGS = --enable-static --disable-shared\
    --with-debug=no --with-zlib=no --with-sax1=no --with-python=no\
    --sysconfdir=$$(COSMOS)/etc --datarootdir=$$(COSMOS)/share\
    --prefix=$$(COSMOS) CFLAGS="-Os"

$(eval $(call DOWNLOAD_SOURCE,lib/libxml2,$(LIBXML2_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/libxml2,$(LIBXML2_CONFIG_ARGS),$(LIBXML2_CONFIG_ARGS)))

o/lib/libxml2/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
