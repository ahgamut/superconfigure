
LIBOGG_SRC := https://github.com/xiph/ogg/releases/download/v1.3.6/libogg-1.3.6.tar.gz

LIBOGG_CONFIG_ARGS = --prefix=$$(COSMOS)\
    --disable-shared --disable-dependency-tracking\
    --build=$$(ARCH)-linux-gnu

$(eval $(call DOWNLOAD_SOURCE,lib/libogg,$(LIBOGG_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/libogg,$(LIBOGG_CONFIG_ARGS),$(LIBOGG_CONFIG_ARGS)))

o/lib/libogg/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
