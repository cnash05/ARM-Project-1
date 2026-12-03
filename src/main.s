// Analyze demo_array using demo_length; store demo_results; return 0.
.text
.global main
.type main, %function
main:
    main:
    // Prologue: main calls analyze_array, so save x29/x30 (16 bytes, aligned).
    stp     x29, x30, [sp, #-16]!
    mov     x29, sp

    // analyze_array(demo_array, demo_length, demo_results)
    ldr     x0, =demo_array       // argument 1: array address
    ldr     x9, =demo_length        // x9 = ADDRESS of demo_length
    ldur    x1, [x9, #0]          // argument 2: the count stored there
    ldr     x2, =demo_results     // argument 3: results address
    bl      analyze_array

    mov     x0, #0                // main returns ???

    // Epilogue: restore x29/x30 and return.
    ldp     x29, x30, [sp], #16
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length
demo_array: .quad -4, 0, 7, -2, 7, 0
demo_length: .quad 6
.bss
.balign 8
.global demo_results
demo_results: .skip 48
