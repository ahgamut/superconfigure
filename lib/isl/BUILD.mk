
ISL_SRC := https://libisl.sourceforge.io/isl-0.28.1.tar.bz2

ISL_CONFIG_ARGS =  --prefix=$$(COSMOS)\
    --disable-shared --disable-dependency-tracking --disable-silent-rules\
    --enable-portable-binary

$(eval $(call DOWNLOAD_SOURCE,lib/isl,$(ISL_SRC)))
$(eval $(call SPECIFY_DEPS,lib/isl,lib/gmp))
$(eval $(call AUTOTOOLS_BUILD,lib/isl,$(ISL_CONFIG_ARGS),$(ISL_CONFIG_ARGS)))

o/lib/isl/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
