
FILE_SRC := https://astron.com/pub/file/file-5.48.tar.gz
FILE_DEPS := cosmo-repo/compress

$(eval $(call DOWNLOAD_SOURCE,cli/file,$(FILE_SRC)))
$(eval $(call SPECIFY_DEPS,cli/file,$(FILE_DEPS)))

FILE_CONFIG_ARGS = --disable-shared --prefix=$$(COSMOS)

$(eval $(call AUTOTOOLS_BUILD,cli/file,$(FILE_CONFIG_ARGS),$(FILE_CONFIG_ARGS)))

o/cli/file/built.fat: FATTEN_COMMAND = $(BASELOC)/config/apelink_folder.sh
o/cli/file/built.fat: BINS = file share/misc
