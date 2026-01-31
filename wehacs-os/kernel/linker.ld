ENTRY(_start)

SECTIONS
{
    /* QEMU loads kernel at 0x40000000, usually we offset it a bit or just load at start.
       Common convention for AArch64 QEMU kernels is 0x40080000 to leave space for DTB/Bootloader stuff at 0x40000000.
    */
    . = 0x40080000;

    .text : {
        *(.text.boot)
        *(.text*)
    }

    .rodata : {
        *(.rodata*)
    }

    .data : {
        *(.data*)
    }

    .bss : {
        . = ALIGN(16);
        __bss_start = .;
        *(.bss*)
        . = ALIGN(16);
        __bss_end = .;
    }

    /DISCARD/ : {
        *(.comment*)
        *(.eh_frame*)
        *(.gcc_except_table*)
    }
}
