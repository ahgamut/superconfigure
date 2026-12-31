
GPERF_SRC := https://ftp.gnu.org/gnu/gperf/gperf-3.3.tar.gz

GPERF_CONFIG_ARGS = --prefix="$$(COSMOS)"\
					CFLAGS="-Os"


$(eval $(call DOWNLOAD_SOURCE,cli/gperf,$(GPERF_SRC)))
$(eval $(call AUTOTOOLS_BUILD,cli/gperf,$(GPERF_CONFIG_ARGS),$(GPERF_CONFIG_ARGS)))

o/cli/gperf/built.fat: BINS = gperf
