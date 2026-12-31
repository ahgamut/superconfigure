
ONIGURUMA_SRC := https://github.com/kkos/oniguruma/releases/download/v6.9.10/onig-6.9.10.tar.gz

ONIGURUMA_CONFIG_ARGS = --prefix=$(COSMOS) --disable-shared --enable-static

$(eval $(call DOWNLOAD_SOURCE,lib/oniguruma,$(ONIGURUMA_SRC)))
o/lib/oniguruma/configured.x86_64: CONFIG_COMMAND = $(BASELOC)/o/lib/oniguruma/onig-*/configure $(ONIGURUMA_CONFIG_ARGS)
o/lib/oniguruma/configured.aarch64: CONFIG_COMMAND = $(BASELOC)/o/lib/oniguruma/onig-*/configure $(ONIGURUMA_CONFIG_ARGS)

o/lib/oniguruma/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
