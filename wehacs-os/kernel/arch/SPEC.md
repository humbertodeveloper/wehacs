# Architecture Specification (ARM64)

## Overview
Handles low-level CPU operations, boot sequence, and exception handling for AArch64.

## Components

### 1. Boot Support (`boot.s`)
-   **Section**: `.text.boot`
-   **Logic**:
    -   Check CPU ID (`mpidr_el1`). Park secondary cores (hang).
    -   Ensure running in EL1. If EL2, drop to EL1.
    -   Set Stack Pointer (`sp`) to top of stack.
    -   Jump to `kmain` in Rust.

### 2. Exceptions (`exceptions.rs`)
-   **Vector Table**: Standard AArch64 vector table (16 entries).
-   **VBAR**: Set `vbar_el1` to the table address.
-   **Handlers**:
    -   Synchronous (SVC, Data Abort, Instruction Abort).
    -   IRQ (Hardware Interrupts).
    -   FIQ (Fast Interrupts).
    -   SError (System Error).
-   **Context**: Save/Restore `x0-x30`, `elr_el1`, `spsr_el1`.

### 3. MMU (`mmu.rs`)
-   **Page Size**: 4KB.
-   **Levels**: 4 Levels (L0, L1, L2, L3) for 48-bit virtual address space.
-   **MAIR**: Memory Attributes (Device vs Normal Cacheable).
-   **TCR**: Translation Control Register config.

## Future (x86_64)
-   This module will eventually have a sibling `x86_64` directory with `gdt`, `idt`, and `paging`.
