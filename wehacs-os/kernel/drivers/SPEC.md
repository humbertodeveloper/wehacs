# Drivers Specification

## Overview
Manages hardware peripherals.

## 1. UART (PL011)
-   **Base Address**: `0x0900_0000` (QEMU Virt standard).
-   **Implementation**:
    -   Initialize: Set baud rate (ignored in QEMU), enable FIFO.
    -   Write Byte: Wait for flag register (`FR`) TXFF (Transmit FIFO Full) to be clear, then write to Data Register (`DR`).
    -   Read Byte: Check RXFE (Receive FIFO Empty), then read `DR`.
-   **Integration**: Implement `core::fmt::Write` trait for `println!` macro support.

## 2. GPIO (Future)
-   Required for LED blinking on real hardware (Raspberry Pi).

## 3. VertIO GPU (Future)
-   For graphical output.
