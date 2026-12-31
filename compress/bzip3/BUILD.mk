BZIP3_SRC := https://github.com/iczelia/bzip3/releases/download/1.5.5/bzip3-1.5.5.tar.gz

BZIP3_CONFIG_ARGS = --prefix=$$(COSMOS) \
		--disable-shared\
		--enable-static\
		--enable-static-exe\
		CFLAGS="-Os"

$(eval $(call DOWNLOAD_SOURCE,compress/bzip3,$(BZIP3_SRC)))
$(eval $(call AUTOTOOLS_BUILD,compress/bzip3,$(BZIP3_CONFIG_ARGS),$(BZIP3_CONFIG_ARGS)))

o/compress/bzip3/built.fat: BINS = bzip3
