LUA_SRC := https://github.com/lua/lua/archive/refs/tags/v5.4.6.tar.gz
LUA_DEPS := lib/ncurses lib/readline

$(eval $(call DOWNLOAD_SOURCE,lang/lua,$(LUA_SRC)))
$(eval $(call SPECIFY_DEPS,lang/lua,$(LUA_DEPS)))

o/lang/lua/patched: PATCH_COMMAND = patch -p0 -i
o/lang/lua/patched: PATCH_FILE = $(BASELOC)/lang/lua/minimal.diff

o/lang/lua/configured.x86_64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/lua/lua-5.4.6/* ./

o/lang/lua/configured.aarch64: \
	CONFIG_COMMAND = cp -r $(BASELOC)/o/lang/lua/lua-5.4.6/* ./

o/lang/lua/installed.x86_64: \
	INSTALL_COMMAND = cp lua $(COSMOS)/bin
o/lang/lua/installed.aarch64: \
	INSTALL_COMMAND = cp lua $(COSMOS)/bin

o/lang/lua/built.fat: FATTEN_COMMAND = $(BASELOC)/config/apelink_folder.sh
o/lang/lua/built.fat: BINS = lua share/terminfo
