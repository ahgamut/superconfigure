
GNUTLS_SRC := https://www.gnupg.org/ftp/gcrypt/gnutls/v3.8/gnutls-3.8.14.tar.xz

$(eval $(call DOWNLOAD_SOURCE,lib/gnutls,$(GNUTLS_SRC)))
$(eval $(call SPECIFY_DEPS,lib/gnutls,lib/nettle lib/libtasn1 compress/brotli lib/certs))

o/lib/gnutls/configured.x86_64:\
	CONFIG_COMMAND = $(BASELOC)/lib/gnutls/config-wrapper

o/lib/gnutls/configured.aarch64:\
	CONFIG_COMMAND = $(BASELOC)/lib/gnutls/config-wrapper

o/lib/gnutls/built.fat: FATTEN_COMMAND = $(DUMMYLINK0)
