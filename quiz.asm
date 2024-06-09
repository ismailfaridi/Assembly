[org 0x0100]

; Only register to register, register to memory, memory to register, constant to memory, and constant to register operations are allowed.
    ; mov ax,10
    ; mov bx,20
    ; mov ax, num1
    ; mov bx, num2

    ; mov [ax], bx
    ; mov [ax], [bx] ;maybe this issue or above

;     mov ax, [bx]

; num1: dw 2,4,6
; num2: dw 2,4,6

; executing one time only in iteration but not (jz loop1)
;     mov ax, 0   ; test
;     mov cx, 4
; loop1:
;     sub cx, 2
;     add ax, 1   ; test increment
;     jz loop1  



; [org 0x0100] 
        
; mov ax, 10
; inc ax
; mov ax, 1
; add ax, 20 ; i guess 21
        
; mov ax, 0x4c00
; int 0x21