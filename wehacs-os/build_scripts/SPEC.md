# Build Scripts Specification

## Overview
This directory contains shell scripts to automate the building and running of Wehacs OS.

## Requirements

### 1. `build.sh`
-   **Purpose**: Compile the kernel and prepare the binary.
-   **Input**: None (implicitly `kernel` crate).
-   **Output**: A raw binary file `target/kernel.bin` (extracted from ELF).
-   **Steps**:
    1.  Invoke `cargo build` for `aarch64-unknown-none` target.
    2.  Use `rust-objcopy` to strip debug symbols and metadata to create a raw flat binary (if needed by loader, although QEMU can load ELF directly, we might prefer flat binary for bare metal later). **Decision**: For now, keep ELF for QEMU `-kernel` but also generate `.bin` for completeness.
    3.  Report success or failure.

### 2. `run.sh`
-   **Purpose**: Launch QEMU with the built kernel.
-   **Input**: `target/aarch64-unknown-none/debug/kernel`.
-   **Flags**:
    -   Machine: `-M virt`
    -   CPU: `-cpu cortex-a53`
    -   Memory: `-m 1G`
    -   Kernel: `-kernel <path_to_elf>`
    -   Serial: `-serial stdio` (Connects guest UART to host terminal).
    -   Display: `-display none` (Headless mode for now).
-   **Behavior**: Should trap `Ctrl-C` to exit QEMU gracefully if possible, or just standard QEMU behavior.

## Dependencies
-   `cargo`
-   `rust-objcopy` (part of `cargo-binutils`)
-   `qemu-system-aarch64`
