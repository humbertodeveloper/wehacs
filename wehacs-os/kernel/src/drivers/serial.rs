use core::fmt;

/// PL011 UART Registers Base Address for QEMU Virt
/// In real hardware this would come from Device Tree
const UART0: *mut u8 = 0x0900_0000 as *mut u8;

pub struct SerialPort;

impl SerialPort {
    pub fn new() -> SerialPort {
        SerialPort
    }

    pub fn init(&self) {
        // QEMU UART is already initialized, but we could set baud rate here.
    }

    pub fn send(&self, byte: u8) {
        unsafe {
            // Write to Data Register (Offset 0x00)
            // In a real driver, we check flags (FR) before writing.
            // For QEMU, it's usually fast enough or buffers.
            core::ptr::write_volatile(UART0, byte);
        }
    }
}

impl fmt::Write for SerialPort {
    fn write_str(&mut self, s: &str) -> fmt::Result {
        for byte in s.bytes() {
            self.send(byte);
        }
        Ok(())
    }
}

// Global instance for macros
pub fn print_str(s: &str) {
    use core::fmt::Write;
    let mut serial = SerialPort::new();
    let _ = serial.write_str(s);
}
