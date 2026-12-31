
PHP_SRC := https://github.com/php/php-src/archive/refs/tags/php-8.3.6.tar.gz

$(eval $(call DOWNLOAD_SOURCE,lang/php,$(PHP_SRC)))
o/lang/php/patched: PATCH_COMMAND = $(DUMMYLINK0)
o/lang/php/setup:  o/lang/php/patched
	cd $(BASELOC)/o/lang/php/php-src-php-8.3.6 && ./buildconf --force $(ERRLOG)
	touch $@

PHP_DEPS := lib/libxml2 cosmo-repo/base lib/openssl
PHP_CONFIG_ARGS = --prefix=$$(COSMOS) --disable-shared \
				  --enable-static --disable-all \
				  --disable-fiber-asm --without-pic

$(eval $(call SPECIFY_DEPS,lang/php,$(PHP_DEPS)))
$(eval $(call AUTOTOOLS_BUILD,lang/php,$(PHP_CONFIG_ARGS),$(PHP_CONFIG_ARGS)))

o/lang/php/configured.x86_64: o/lang/php/setup
o/lang/php/configured.aarch64: o/lang/php/setup

o/lang/php/built.fat: \
	BINS = php
