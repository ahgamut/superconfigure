
TCL_SRC := https://sourceforge.net/projects/tcl/files/Tcl/9.1.0/tcl-core9.1.0-src.tar.gz/download
TCL_DEPS := cosmo-repo/base

TCL_CONFIG_ARGS = --prefix=$(COSMOS) --disable-shared \
				  --enable-static --enable-threads \
				  --disable-rpath --disable-load --disable-zipfs \
				  --enable--symbols --disable-langinfo \
				  --disable-dll-unloading \
				  CFLAGS="-Wno-incompatible-pointer-types"

$(eval $(call DOWNLOAD_SOURCE,lang/tcl,$(TCL_SRC)))
$(eval $(call SPECIFY_DEPS,lang/tcl,$(TCL_DEPS)))

o/lang/tcl/configured.x86_64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/tcl/tcl*/* ./ && ./unix/configure $(TCL_CONFIG_ARGS)
o/lang/tcl/configured.aarch64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/tcl/tcl*/* ./ && ./unix/configure $(TCL_CONFIG_ARGS)

o/lang/tcl/built.fat: FATTEN_COMMAND = $(BASELOC)/config/apelink_folder.sh
o/lang/tcl/built.fat: BINS = tclsh9.1 share/tcl share/tcl9
