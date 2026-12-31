
ECT_SRC := https://github.com/fhanau/Efficient-Compression-Tool
ECT_COMMIT := 9aabc23d73899ae55c1de292592fed6eb6217f66
ECT_DEPS := lib/libpng

ECT_CONFIG_ARGS = -DCMAKE_BUILD_SHARED=OFF\
	-DCMAKE_POLICY_VERSION_MINIMUM=3.10 \
	-DCMAKE_BUILD_STATIC=ON\
	-DCMAKE_C_FLAGS="-DPNG_ARM_NEON_OPT=0"\
	-DCMAKE_CXX_FLAGS="-std=c++14 -DPNG_ARM_NEON_OPT=0"\
	-DTARGET_ARCH="$(ARCH)" \
    -DCMAKE_INSTALL_PREFIX="$(COSMOS)"


o/cli/ect/downloaded: \
	DL_COMMAND = rm -rf Efficient-Compression-Tool &&\
		git init --quiet Efficient-Compression-Tool &&\
		git -C Efficient-Compression-Tool remote add origin $(ECT_SRC) &&\
		git -C Efficient-Compression-Tool fetch --quiet --depth=1 origin $(ECT_COMMIT) &&\
		git -C Efficient-Compression-Tool checkout --quiet --detach $(ECT_COMMIT) &&\
		test "$$(git -C Efficient-Compression-Tool rev-parse HEAD)" = "$(ECT_COMMIT)" &&\
		git -C Efficient-Compression-Tool submodule update --init --recursive --depth=1

o/cli/ect/checked: CHECK_COMMAND = $(DUMMYLINK0)
o/cli/ect/patched: PATCH_FILE = $(BASELOC)/cli/ect/minimal.diff

o/cli/ect/configured.x86_64: \
	CONFIG_COMMAND = cmake -G Ninja $(BASELOC)/o/cli/ect/Efficient-Compression-Tool/src $(ECT_CONFIG_ARGS)
o/cli/ect/configured.aarch64: \
	CONFIG_COMMAND = cmake -G Ninja $(BASELOC)/o/cli/ect/Efficient-Compression-Tool/src $(ECT_CONFIG_ARGS)

o/cli/ect/built.x86_64: BUILD_COMMAND = ninja -j$(MAXPROC)
o/cli/ect/built.aarch64: BUILD_COMMAND = ninja -j$(MAXPROC)

o/cli/ect/installed.x86_64: INSTALL_COMMAND = ninja -j$(MAXPROC) install
o/cli/ect/installed.aarch64: INSTALL_COMMAND = ninja -j$(MAXPROC) install

$(eval $(call SPECIFY_DEPS,cli/ect,$(ECT_DEPS)))

o/cli/ect/built.fat: \
	BINS = ect
