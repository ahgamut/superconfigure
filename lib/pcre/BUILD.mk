
PCRE_SRC := https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.50/pcre2-10.50.tar.gz

PCRE_CONFIG_ARGS = --disable-shared --enable-static\
    --without-pic --prefix=$$(COSMOS)\
    CFLAGS="-Os"

$(eval $(call DOWNLOAD_SOURCE,lib/pcre,$(PCRE_SRC)))
$(eval $(call AUTOTOOLS_BUILD,lib/pcre,$(PCRE_CONFIG_ARGS),$(PCRE_CONFIG_ARGS)))

o/lib/pcre/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
