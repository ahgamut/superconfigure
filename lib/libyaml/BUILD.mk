
LIBYAML_SRC := https://github.com/yaml/libyaml/releases/download/0.2.7/yaml-0.2.7.tar.gz

LIBYAML_CONFIG_ARGS =  --without-pic --with-gnu-ld\
    --disable-shared --enable-static\
    --prefix=$(COSMOS)\
    CFLAGS="-Os"

$(eval $(call DOWNLOAD_SOURCE,lib/libyaml,$(LIBYAML_SRC)))
o/lib/libyaml/configured.x86_64: CONFIG_COMMAND = $(BASELOC)/o/lib/libyaml/yaml-*/configure $(LIBYAML_CONFIG_ARGS)
o/lib/libyaml/configured.aarch64: CONFIG_COMMAND = $(BASELOC)/o/lib/libyaml/yaml-*/configure $(LIBYAML_CONFIG_ARGS)

o/lib/libyaml/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
