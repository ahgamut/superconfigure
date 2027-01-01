
PHP_SRC := https://www.php.net/distributions/php-8.6.1.tar.gz

$(eval $(call DOWNLOAD_SOURCE,lang/php,$(PHP_SRC)))
o/lang/php/patched: PATCH_COMMAND = $(DUMMYLINK0)

PHP_DEPS := lib/libxml2 cosmo-repo/base lib/openssl
PHP_CONFIG_ARGS = --prefix=$$(COSMOS) --disable-shared \
				  --enable-static --disable-all \
				  --disable-fiber-asm --disable-opcache-jit --disable-pic

$(eval $(call SPECIFY_DEPS,lang/php,$(PHP_DEPS)))
$(eval $(call AUTOTOOLS_BUILD,lang/php,$(PHP_CONFIG_ARGS),$(PHP_CONFIG_ARGS)))

o/lang/php/built.fat: \
	BINS = php
