
JANET_SRC := https://github.com/janet-lang/janet/archive/refs/tags/v1.43.1.tar.gz

$(eval $(call DOWNLOAD_SOURCE,lang/janet,$(JANET_SRC)))
o/lang/janet/patched: PATCH_COMMAND = $(DUMMYLINK0)

o/lang/janet/configured.x86_64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/janet/janet-1.43.1/* ./

o/lang/janet/configured.aarch64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/janet/janet-1.43.1/* ./

o/lang/janet/built.x86_64: \
	BUILD_COMMAND = make PREFIX=$(COSMOS) HAS_SHARED=0 JANET_NO_AMALG=1 JANET_BUILD='"\"local\""'

o/lang/janet/built.aarch64: \
	BUILD_COMMAND = make PREFIX=$(COSMOS) HAS_SHARED=0 JANET_NO_AMALG=1 JANET_BUILD='"\"local\""'

o/lang/janet/installed.x86_64: \
	INSTALL_COMMAND = cp build/janet $(COSMOS)/bin/

o/lang/janet/installed.aarch64: \
	INSTALL_COMMAND = cp build/janet $(COSMOS)/bin/

o/lang/janet/built.fat: \
	BINS = janet
