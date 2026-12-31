
LLVM_SRC := https://github.com/llvm/llvm-project/archive/refs/tags/llvmorg-23.1.8.tar.gz
LLVM_DEPS := cosmo-repo/base
LLVM_BINS := clang-23 clang-format llc 

$(eval $(call DOWNLOAD_SOURCE,compiler/llvm,$(LLVM_SRC)))
$(eval $(call SPECIFY_DEPS,compiler/llvm,$(LLVM_DEPS)))

o/compiler/llvm/configured.x86_64: CONFIG_COMMAND = $(BASELOC)/compiler/llvm/config-wrapper
o/compiler/llvm/configured.aarch64: CONFIG_COMMAND = $(BASELOC)/compiler/llvm/config-wrapper

o/compiler/llvm/built.x86_64: BUILD_COMMAND = ninja -j$(MAXPROC) llc
o/compiler/llvm/built.aarch64: BUILD_COMMAND = ninja -j$(MAXPROC) llc

o/compiler/llvm/installed.x86_64: INSTALL_COMMAND = ninja install && cp bin/llc $(COSMOS)/bin/llc && ninja clean
o/compiler/llvm/installed.aarch64: INSTALL_COMMAND = ninja install && cp bin/llc $(COSMOS)/bin/llc && ninja clean

o/compiler/llvm/built.fat: BINS = $(LLVM_BINS)

llvm: o/compiler/llvm/built.fat
.PHONY: llvm
