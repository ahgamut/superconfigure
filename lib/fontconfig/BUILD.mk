FONTCONFIG_SRC := https://freedesktop.org/software/fontconfig/release/fontconfig-2.16.0.tar.xz
FONTCONFIG_DEPS := lib/freetype lib/libexpat lib/libxml2 cli/gperf

FONTCONFIG_CONFIG_ARGS = --enable-static --disable-shared\
					   --prefix=$$(COSMOS) --sysconfdir=$$(COSMOS)/etc --datarootdir=$$(COSMOS)/share\
    					CFLAGS="-Os" GPERF="$$(BASELOC)/cosmos/x86_64/bin/gperf"

$(eval $(call DOWNLOAD_SOURCE,lib/fontconfig,$(FONTCONFIG_SRC)))
$(eval $(call SPECIFY_DEPS,lib/fontconfig,$(FONTCONFIG_DEPS)))
$(eval $(call AUTOTOOLS_BUILD,lib/fontconfig,$(FONTCONFIG_CONFIG_ARGS),$(FONTCONFIG_CONFIG_ARGS)))

o/lib/fontconfig/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
