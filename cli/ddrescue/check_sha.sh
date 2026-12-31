#!/bin/sh
set -e

sha256sum --check check.signature || exit 1
SRC_FILE=$(cat check.signature | sed 's/^[0-9a-f]*\s*//g')

echo "check successful. extracting from $SRC_FILE"
test "$SRC_FILE" = "sources.tar.lz"
tar --lzip -xf sources.tar.lz
