pub mod aarch64 {
    use core::arch::global_asm;
    // Include the assembly file
    global_asm!(include_str!("arch/aarch64/boot.s"));
    
    pub mod exceptions;
    pub mod mmu;
}

// Re-export what is needed
pub use aarch64::*;
