# System & Process Specification

## Overview
Handles processes, scheduling, and system calls.

## 1. System Calls
-   **Mechanism**: `svc #0` instruction.
-   **Handler**: Synchronous Exception handler in `arch/exceptions.rs` decodes ESR_EL1.
-   **Registers**:
    -   `x8`: Syscall Number.
    -   `x0-x7`: Arguments.
    -   `x0`: Return value.

## 2. Process Control Block (PCB)
-   **Fields**:
    -   PID (Process ID).
    -   State (Running, Ready, Blocked).
    -   Context (Saved Registers).
    -   Page Table Pointer (`ttbr0_el1`).

## 3. Scheduler
-   **Algorithm**: Round Robin (initial).
-   **Trigger**: Timer Interrupt (CNTP_TVAL_EL0).
