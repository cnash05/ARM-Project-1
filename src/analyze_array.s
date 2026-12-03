// x0=array, x1=length, x2=48-byte results; calls both helpers for each element.
.text
.global analyze_array
.type analyze_array, %function
analyze_array:
    analyze_array:
    // Prologue: save frame pointer, return address, and the
    // callee-saved registers this procedure uses (48 bytes, 16-aligned).
    stp     x29, x30, [sp, #-48]!
    mov     x29, sp
    stp     x19, x20, [sp, #16]
    stp     x21, x22, [sp, #32]

    // Callee-saved registers keep their values across bl calls.
    mov     x19, x0             // x19 = address of current element
    mov     x20, x1             // x20 = elements remaining
    mov     x21, x2             // x21 = results address

    // Initialize all six result fields to zero.
    stur    xzr, [x21, #0]
    stur    xzr, [x21, #8]
    stur    xzr, [x21, #16]
    stur    xzr, [x21, #24]
    stur    xzr, [x21, #32]
    stur    xzr, [x21, #40]
    cbz     x20, .Ldone         // empty array: never read the array

    // Minimum and maximum start as the first element.
    ldur    x9, [x19, #0]
    stur    x9, [x21, #0]     // minimum
    stur    x9, [x21, #8]     // maximum

.Lloop:
    ldur    x22, [x19, #0]      // x22 = current element (survives calls)

    // sum += element
    ldur    x9, [x21, #16]     // sum field
    add     x9, x9, x22
    stur    x9, [x21, #16]     // sum field

    // update_min_max(element, results)
    mov     x0, x22
    mov     x1, x21
    bl      update_min_max

    // classify_value(element) -> -1 / 0 / 1 in x0
    mov     x0, x22
    bl      classify_value
    cmp     x0, #0
    b.lt    .Lnegative
    b.eq    .Lzero

    // positive count += 1
    ldur    x9, [x21, #24]
    add     x9, x9, #1
    stur    x9, [x21, #24]
    b       .Lnext
.Lnegative:
    // negative count += 1
    ldur    x9, [x21, #32]
    add     x9, x9, #1
    stur    x9, [x21, #32]
    b       .Lnext
.Lzero:
    // zero count += 1
    ldur    x9, [x21, #40]
    add     x9, x9, #1
    stur    x9, [x21, #40]

.Lnext:
    add     x19, x19, #8      // move to next element (how many bytes is a .quad?)
    sub     x20, x20, #1        // one fewer element remaining
    cbnz    x20, .Lloop         // repeat while elements remain

.Ldone:
    // Epilogue: restore saved registers in reverse order.
    ldp     x21, x22, [sp, #32]
    ldp     x19, x20, [sp, #16]
    ldp     x29, x30, [sp], #48
    ret
.size analyze_array, .-analyze_array
.section .note.GNU-stack,"",@progbits
