
ENT_SRC := https://github.com/Fourmilab/ent_random_sequence_tester
ENT_COMMIT := 388d2cc499813e6865e833a66b612172a1674efc

o/cli/ent/downloaded: \
	DL_COMMAND = rm -rf ent_random_sequence_tester &&\
		git init --quiet ent_random_sequence_tester &&\
		git -C ent_random_sequence_tester remote add origin $(ENT_SRC) &&\
		git -C ent_random_sequence_tester fetch --quiet --depth=1 origin $(ENT_COMMIT) &&\
		git -C ent_random_sequence_tester checkout --quiet --detach $(ENT_COMMIT) &&\
		test "$$(git -C ent_random_sequence_tester rev-parse HEAD)" = "$(ENT_COMMIT)"

o/cli/ent/checked: CHECK_COMMAND = $(DUMMYLINK0)
o/cli/ent/patched: PATCH_FILE = $(BASELOC)/cli/ent/minimal.diff

o/cli/ent/configured.x86_64: CONFIG_COMMAND = cp -r $(BASELOC)/o/cli/ent/ent_random_sequence_tester/src/* .
o/cli/ent/installed.x86_64: INSTALL_COMMAND = cp ./ent $(COSMOS)/bin

o/cli/ent/configured.aarch64: CONFIG_COMMAND = cp -r $(BASELOC)/o/cli/ent/ent_random_sequence_tester/src/* .
o/cli/ent/installed.aarch64: INSTALL_COMMAND = cp ./ent $(COSMOS)/bin

o/cli/ent/built.fat: BINS = ent
