
DDRESCUE_SRC := https://ftp.gnu.org/gnu/ddrescue/ddrescue-1.30.tar.lz

$(eval $(call DOWNLOAD_SOURCE,cli/ddrescue,$(DDRESCUE_SRC)))
o/cli/ddrescue/checked: CHECK_COMMAND = $(BASELOC)/cli/ddrescue/check_sha.sh

DDRESCUE_CONFIG_ARGS = --prefix="$$(COSMOS)"\
    CFLAGS="-Os"

$(eval $(call AUTOTOOLS_BUILD,cli/ddrescue,$(DDRESCUE_CONFIG_ARGS),$(DDRESCUE_CONFIG_ARGS)))

o/cli/ddrescue/built.fat: BINS = ddrescue ddrescuelog
