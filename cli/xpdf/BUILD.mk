XPDF_SRC := https://dl.xpdfreader.com/xpdf-4.06.tar.gz
XPDF_DEPS := lib/libpng lib/freetype lib/fontconfig

XPDF_CONFIG_ARGS = -DCMAKE_BUILD_SHARED=OFF\
	-DCMAKE_POLICY_VERSION_MINIMUM=3.5\
	-DCMAKE_BUILD_STATIC=ON\
	-DCMAKE_C_FLAGS="-I$$(COSMOS)/include"\
	-DCMAKE_CXX_FLAGS="-std=c++20 -I$$(COSMOS)/include"\
	-DCMAKE_INSTALL_OLDINCLUDEDIR="$$(COSMOS)/include"\
	-DFREETYPE_DIR="$$(COSMOS)"\
	-DFREETYPE_INCLUDE_DIR_ft2build="$$(COSMOS)/include/freetype2"\
	-DFREETYPE_INCLUDE_DIR_freetype_freetype="$$(COSMOS)/include/freetype2"\
	-DFREETYPE_LIBRARY="$$(COSMOS)/lib/libfreetype.a"\
	-DZLIB_ROOT="$$(COSMOS)"\
	-DZLIB_USE_STATIC_LIBS=ON\
	-DZLIB_INCLUDE_DIR="$$(COSMOS)/include"\
	-DZLIB_LIBRARY="$$(COSMOS)/lib/libz.a"\
	-DZLIB_LIBRARY_RELEASE="$$(COSMOS)/lib/libz.a"\
	-DPNG_PNG_INCLUDE_DIR="$$(COSMOS)/include/libpng16"\
	-DPNG_LIBRARY="$$(COSMOS)/lib/libpng16.a"\
	-DPNG_LIBRARY_RELEASE="$$(COSMOS)/lib/libpng16.a"\
	-DFONTCONFIG_LIBRARY:STRING="$$(COSMOS)/lib/libfontconfig.a;$$(COSMOS)/lib/libfreetype.a;$$(COSMOS)/lib/libexpat.a;-Wl,-l,m"\
	-DCMAKE_INSTALL_PREFIX="$$(COSMOS)"

$(eval $(call DOWNLOAD_SOURCE,cli/xpdf,$(XPDF_SRC)))
$(eval $(call SPECIFY_DEPS,cli/xpdf,$(XPDF_DEPS)))
$(eval $(call CMAKE_BUILD,cli/xpdf,$(XPDF_CONFIG_ARGS),$(XPDF_CONFIG_ARGS)))

o/cli/xpdf/built.fat: \
	BINS = pdfdetach pdffonts pdfimages pdfinfo pdftohtml pdftopng pdftoppm pdftops pdftotext 
