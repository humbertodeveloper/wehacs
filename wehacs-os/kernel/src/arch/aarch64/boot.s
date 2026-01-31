.section .text.boot
.global _start

_start:
    // 1. Check if we are on the primary core (MPIDR_EL1)
    mrs x0, mpidr_el1
    and x0, x0, #0xFF
    cbz x0, master_core

hang:
    wfe
    b hang

master_core:
    // 2. Clear BSS (Assuming we need to, though often loader does it, good practice)
    ldr x0, =__bss_start
    ldr x1, =__bss_end
    
clear_bss:
    cmp x0, x1
    b.eq run_kernel
    str xzr, [x0], #8
    b clear_bss

run_kernel:
    // 3. Set up stack pointer
    // We place stack below the kernel text or in a dedicated area.
    // For now, let's just use some high memory offset or just below .text?
    // Let's assume 0x40000000 is safe base, growing down
    ldr x0, =_start
    mov sp, x0

    // 4. Jump to Rust
    bl kmain
    
    // Should not return
    b hang
