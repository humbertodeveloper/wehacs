#!/bin/bash
set -e

# Configuration based on SPEC.md
KERNEL_ELF="target/aarch64-unknown-none/debug/kernel"

if [ ! -f "$KERNEL_ELF" ]; then
    echo "Error: Kernel not found at $KERNEL_ELF. Run build.sh first."
    exit 1
fi

echo "Starting QEMU..."
echo "Press Ctrl+A, X to exit."

qemu-system-aarch64 \
    -M virt \
    -cpu cortex-a53 \
    -m 1G \
    -kernel $KERNEL_ELF \
    -serial stdio \
    -display none
