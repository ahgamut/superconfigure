
DASH_SRC := https://git.kernel.org/pub/scm/utils/dash/dash.git
DASH_COMMIT := 0a896bfccbefdd5e79ae8ef6061f7e17e20c03f4

DASH_CONFIG_ARGS = --enable-static --disable-lineno\
				   --disable-fnmatch --disable-glob\
				   --without-libedit\
				   --prefix=$$(COSMOS)\
				   CPPFLAGS="-D_COSMO_SOURCE"

o/cli/dash/checked: CHECK_COMMAND = $(DUMMYLINK0)

o/cli/dash/downloaded: \
	DL_COMMAND = rm -rf dash &&\
		git init --quiet dash &&\
		git -C dash remote add origin $(DASH_SRC) &&\
		git -C dash fetch --quiet --depth=1 origin $(DASH_COMMIT) &&\
		git -C dash checkout --quiet --detach $(DASH_COMMIT) &&\
		test "$$(git -C dash rev-parse HEAD)" = "$(DASH_COMMIT)"

o/cli/dash/patched: PATCH_COMMAND = $(PATCH_DEFAULT)
o/cli/dash/patched: PATCH_FILE = $(BASELOC)/cli/dash/minimal.diff

o/cli/dash/setup: o/cli/dash/patched
	cd o/cli/dash/dash* && ./autogen.sh $(ERRLOG)
	touch $@

o/cli/dash/configured.x86_64: o/cli/dash/setup
o/cli/dash/configured.aarch64: o/cli/dash/setup

$(eval $(call AUTOTOOLS_BUILD,cli/dash,$(DASH_CONFIG_ARGS),$(DASH_CONFIG_ARGS)))

o/cli/dash/built.fat: BINS = dash
