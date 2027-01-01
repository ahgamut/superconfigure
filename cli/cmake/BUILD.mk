
CMAKE_SRC := https://github.com/Kitware/CMake/releases/download/v4.5.2/cmake-4.5.2.tar.gz

CMAKE_DEPS := lib/openssl

CMAKE_CONFIG_ARGS = -DBUILD_SHARED_LIBS=OFF\
    -DCMAKE_BUILD_STATIC=ON\
    -DBUILD_TESTING=OFF\
    -DCOSMOPOLITAN=ON\
    -DICONV_INCLUDE_DIR="$$(COSMOCC)/include"\
	-DCMAKE_IGNORE_PREFIX_PATH="/usr/;/usr/include"\
    -DCMAKE_INSTALL_PREFIX="$$(COSMOS)"

$(eval $(call SPECIFY_DEPS,cli/cmake,$(CMAKE_DEPS)))
$(eval $(call DOWNLOAD_SOURCE,cli/cmake,$(CMAKE_SRC)))
$(eval $(call CMAKE_BUILD,cli/cmake,$(CMAKE_CONFIG_ARGS),$(CMAKE_CONFIG_ARGS)))

o/cli/cmake/built.fat: FATTEN_COMMAND = $(BASELOC)/config/apelink_folder.sh
o/cli/cmake/built.fat: BINS = cmake share/cmake-4.5
