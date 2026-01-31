# Kernel Specification

## Overview
The kernel is the core component of Wehacs OS. It runs in EL1 (Exception Level 1) on ARM64.

## Entry Point
-   **File**: `src/arch/aarch64/boot.s` (Assembly) -> `src/main.rs` (Rust).
-   **Symbol**: `_start`.
-   **Responsibility**:
    1.  Setup stack pointer (`sp`).
    2.  Zero out BSS section (if not done by loader).
    3.  Jump to `rust_main` (or `kmain`).

## Memory Layout
-   **Virtual Base**: TBD (Identity mapped initially for QEMU).
-   **Stack Size**: 16KB boot stack.

## Sub-Modules
1.  **`arch`**: Hardware-dependent code (boot, context switch, exceptions).
2.  **`drivers`**: Device drivers (UART, Timer).
3.  **`memory`**: Physical and Virtual memory management.
4.  **`sys`**: System calls and process scheduling.
5.  **`panic`**: Panic handler (required for `#![no_std]`).

## Panic Handling
-   **Behavior**: Print "PANIC: <message>" to UART.
-   **Action**: Loop infinitely (`loop {}`) or `wfi` (Wait For Interrupt).

## Cargo Configuration
-   `crate-type = ["bin"]`
-   `edition = "2021"`
-   Dependencies: `volatile`, `lazy_static` (or `spin` locks).
