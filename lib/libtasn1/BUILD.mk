LIBTASN1_SRC := https://ftp.gnu.org/gnu/libtasn1/libtasn1-4.21.0.tar.gz

LIBTASN1_CONFIG_ARGS = --prefix="$$(COSMOS)"\
    --enable-static --disable-shared --without-pic\
    --disable-doc\
    CFLAGS="-Os"

$(eval $(call DOWNLOAD_SOURCE,lib/libtasn1,$(LIBTASN1_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/libtasn1,$(LIBTASN1_CONFIG_ARGS),$(LIBTASN1_CONFIG_ARGS)))

o/lib/libtasn1/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
