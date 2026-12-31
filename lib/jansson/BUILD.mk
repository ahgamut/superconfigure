
JANSSON_SRC := https://github.com/akheron/jansson/releases/download/v2.15.1/jansson-2.15.1.tar.bz2

JANSSON_CONFIG_ARGS = --disable-shared --enable-static\
    --prefix=$$(COSMOS)\
	--disable-urandom --disable-windows-cryptoapi\
	--disable-Bsymbolic --without-pic\
    --sysconfdir=$$(COSMOS)/share --datarootdir=$$(COSMOS)/share\
    CFLAGS="-Os"


$(eval $(call DOWNLOAD_SOURCE,lib/jansson,$(JANSSON_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/jansson,$(JANSSON_CONFIG_ARGS),$(JANSSON_CONFIG_ARGS)))

o/lib/jansson/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
