[org 0x0100]

    jmp start ; Unconditional jump to start of program over data

; Data in memory ("db" define byte directory, 8 bits each element)
VUID:           db 2, 2, 0, 4, 0, 6, 0, 1, 6    ; original VUID
largestDigit:   db 0                            ; it store largest digit of original VUID
subResult:      db 0, 0, 0, 0, 0, 0, 0, 0, 0    ; it store subtraction result of VUID from LargestDigit
sortedVUID:     db 0, 0, 0, 0, 0, 0, 0, 0, 0    ; it store ascending VUID
swap:           db 0                            ; flag 0 mean no-swap, 1 mean swap

; Start of program
start:
    mov cx, 9       ; counter
    mov bl, 0
    mov si, VUID    ; si pointing to VUID

    checkMax:
        mov al, [si]    ; load number in al
        cmp al, bl
        jl nextNum      ; Jump if less (dest<source)
        mov bl, al

    nextNum:
        inc si
        dec cx
        jnz checkMax    ; Jump if not zero

    mov [largestDigit], bl
    mov si, VUID
    mov di, 0
    mov cx, 9
    mov bl, 0

subtractLoop:
    mov al, [si]
    mov bl, [largestDigit]
    sub bl, al
    mov [subResult + di], bl
    mov [sortedVUID + di], bl
    inc si
    inc di
    dec cx
    jnz subtractLoop  ; Jump if not zero

    mov bx, sortedVUID
    mov cx, 8

mainLoop:
    mov si, 0
    mov byte[swap], 0

    innerLoop:
        mov al, [bx + si]
        cmp al, [bx + si + 1]
        jbe noSwap          ; Jump if below or equal

        mov dl, [bx + si + 1]
        mov [bx + si], dl
        mov [bx + si + 1], al
        mov byte[swap], 1

    noSwap:
        add si, 1
        cmp si, cx
        jne innerLoop       ; Jump if not equal
        cmp byte[swap], 1
        je mainLoop         ; Jump if equal

mov ax, 0x4c00
int 0x21