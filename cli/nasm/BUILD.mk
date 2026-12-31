
NASM_SRC := https://nasm.us/pub/nasm/releasebuilds/3.02/nasm-3.02.tar.bz2

$(eval $(call DOWNLOAD_SOURCE,cli/nasm,$(NASM_SRC)))

NASM_CONFIG_ARGS = --prefix="$$(COSMOS)"\
				   --disable-lto --disable-gc \
				   --disable-gdb \
				   --disable-pedantic \
				   CFLAGS="-Os"

$(eval $(call AUTOTOOLS_BUILD,cli/nasm,$(NASM_CONFIG_ARGS),$(NASM_CONFIG_ARGS)))

o/cli/nasm/built.fat: BINS = nasm ndisasm
