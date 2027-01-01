
JQ_SRC := https://github.com/jqlang/jq/releases/download/jq-1.8.2/jq-1.8.2.tar.gz

JQ_DEPS := lib/oniguruma

JQ_CONFIG_ARGS = --prefix="$$(COSMOS)"\
    CFLAGS="-Os" --disable-shared --enable-static

$(eval $(call DOWNLOAD_SOURCE,cli/jq,$(JQ_SRC)))
$(eval $(call SPECIFY_DEPS,cli/jq,$(JQ_DEPS)))
$(eval $(call AUTOTOOLS_BUILD,cli/jq,$(JQ_CONFIG_ARGS),$(JQ_CONFIG_ARGS)))

o/cli/jq/built.fat: BINS = jq
