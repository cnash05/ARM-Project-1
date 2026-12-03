// x0=value -> x0=-1/0/1 for negative/zero/positive.
.text
.global classify_value
.type classify_value, %function
classify_value:
    cmp     x0, #0              // compare value with zero (signed)
    b.lt    .Lnegative          // value < 0  -> -1
    b.eq    .Lzero              // value == 0 -> 0
    mov     x0, #1              // value > 0  -> 1
    ret
.Lnegative:
    mov     x0, #-1
    ret
.Lzero:
    mov     x0, #0
    ret
.size classify_value, .-classify_value
.section .note.GNU-stack,"",@progbits
