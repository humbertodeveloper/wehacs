#![no_std]
#![no_main]

mod arch;
mod drivers;

use core::panic::PanicInfo;

// Define module structure here so main can see them if not using lib.rs root
// Actually, since this is a bin crate, main.rs is the root.
// We can use the lib.rs modules if we refer to them or declaration here.
// For simplicity in a single crate, we declare mods here.

#[panic_handler]
fn panic(_info: &PanicInfo) -> ! {
    loop {}
}

#[no_mangle]
pub extern "C" fn kmain() -> ! {
    drivers::serial::print_str("Hello from Wehacs OS (Rust/ARM64)!\n");
    drivers::serial::print_str("Spec-Driven Development Initialized.\n");
    
    loop {}
}

// Minimal stubs for modules to allow compilation
/*
mod memory {
    pub mod frame_allocator {}
    pub mod heap {}
    pub mod paging {}
}
mod sys {
    pub mod syscalls {}
    pub mod process {}
}*/
