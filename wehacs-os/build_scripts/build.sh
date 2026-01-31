#!/bin/bash
set -e

# Configuration based on SPEC.md
TARGET="aarch64-unknown-none"
KERNEL_ELF="target/${TARGET}/debug/kernel"
KERNEL_BIN="target/kernel.bin"

# 1. Build the kernel
echo "Building Wehacs OS Kernel ($TARGET)..."
cargo build --package kernel --target $TARGET

# 2. Extract binary (optional per SPEC, but good practice)
# Check if rust-objcopy is available
if command -v rust-objcopy &> /dev/null; then
    echo "Files size:"
    du -h $KERNEL_ELF
else
    echo "Warning: rust-objcopy not found. Install with 'cargo install cargo-binutils; rustup component add llvm-tools-preview'"
fi

echo "Build Complete."
