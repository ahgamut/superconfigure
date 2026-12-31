
SED_SRC := https://ftp.gnu.org/gnu/sed/sed-4.10.tar.gz

SED_CONFIG_ARGS = --prefix="$$(COSMOS)"\
    --disable-silent-rules --disable-dependency-tracking \
    --disable-assert --disable-gcc-warnings \
    --disable-nls --disable-rpath --disable-acl \
    --without-selinux --with-gnu-ld=yes\
    --without-libiconv-prefix\
    CFLAGS="-Os" CPPFLAGS="-D_COSMO_SOURCE"

$(eval $(call DOWNLOAD_SOURCE,cli/sed,$(SED_SRC)))
$(eval $(call AUTOTOOLS_BUILD,cli/sed,$(SED_CONFIG_ARGS),$(SED_CONFIG_ARGS)))

o/cli/sed/built.x86_64: BUILD_COMMAND = $(BUILD_DEFAULT) SUBDIRS="po ."
o/cli/sed/built.aarch64: BUILD_COMMAND = $(BUILD_DEFAULT) SUBDIRS="po ."
o/cli/sed/installed.x86_64: INSTALL_COMMAND = $(INSTALL_DEFAULT) SUBDIRS="po ."
o/cli/sed/installed.aarch64: INSTALL_COMMAND = $(INSTALL_DEFAULT) SUBDIRS="po ."

o/cli/sed/built.fat: BINS = sed
