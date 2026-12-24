/* Folds the runtime's thousands of sections into a few; build.sh explains why. */
SECTIONS {
  .text : { KEEP(*(.text.frt_*)) *(.text .text.*) }
  .rodata : { *(.rodata .rodata.*) }
  .data.rel.ro : { *(.data.rel.ro .data.rel.ro.*) }
  .data : { *(.data .data.*) }
  .bss : { *(.bss .bss.*) }
}
