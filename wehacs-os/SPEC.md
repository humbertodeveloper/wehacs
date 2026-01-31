# Wehacs OS - Root Specification

## Overview
Wehacs OS is a UNIX-like operating system written in Rust, targeting ARM64 (`aarch64`) architecture initially, with a monolithic but modular kernel design.

## Core Principles
1.  **Safety**: Use Rust's memory safety guarantees where possible (minimize `unsafe`).
2.  **Modularity**: Code organized into clear modules (Drivers, Memory, Arch, Sys).
3.  **Spec-Driven**: All implementation details are defined in this SPEC hierarchy before coding.
4.  **Simplicity**: Start with a minimal bootable kernel (UART Hello World) and expand.

## Technology Stack
-   **Language**: Rust 2021 (Stable).
-   **Architecture**: `aarch64` (ARMv8).
-   **Target**: `aarch64-unknown-none`.
-   **Build System**: Cargo + Makefile for orchestration.
-   **Emulator**: QEMU (`qemu-system-aarch64`).
-   **Boot Protocol**: Direct Kernel Boot (QEMU `-kernel` loader) initially.

## Global Directory Structure
-   `/build_scripts`: Tools for building (cargo) and running (qemu).
-   `/kernel`: The core OS kernel (execution ring EL1).
-   `/user`: User-space applications (Ring EL0) - Future Scope.

## Integration Tests
-   Each module should be testable where possible.
-   Integration tests run via QEMU using a custom test runner (future).
