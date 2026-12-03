// x0=value, x1=results pointer; update only fields at offsets 0 and 8.
.text
.global update_min_max
.type update_min_max, %function
update_min_max:
        ldur    x2, [x1, #0]        // x2 = current minimum
    cmp     x0, x2              // compare value with minimum
    b.ge   .Lcheck_max         // if value is NOT smaller, skip the store
    stur    x0, [x1, #0]      // new minimum
.Lcheck_max:
    ldur    x3, [x1, #8]      // x3 = current maximum
    cmp     x0, x3              // compare value with maximum
    b.le   .Ldone              // if value is NOT larger, skip the store
    stur    x0, [x1, #8]      // new maximum
.Ldone:
    ret
.size update_min_max, .-update_min_max
.section .note.GNU-stack,"",@progbits
