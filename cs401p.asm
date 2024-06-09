[org 0x0100]
    jmp start   ; unconditional jump to skip the data

VUID:           db 2,2,0,4,0,6,0,1,6    ; original VUID
minValueFound:  db 0                    ; store minimum value found during sorting
sumOfElements:  db 0,0,0,0,0,0,0,0,0    ; store the sum of elements from VUID and minValueFound (reserving one byte)
sortedElements: db 0,0,0,0,0,0,0,0,0    ; store the sorted elements
swapFlag:       db 0                    ; indicate if a swap occurred during sorting

start:
    mov cx, 8 
    mov bl, 9 
    mov si, VUID    ; point to VUID

    findMinValue:
        mov al, [si]
        cmp al, bl
        jge checkNext
        cmp al, 0
        jz checkNext
        mov bl, al 

    checkNext:
        inc si
        dec cx
        jnz findMinValue
        mov [minValueFound], bl
        mov si, VUID
        mov di, 0
        mov cx, 9
        mov bl, 0

calculateSums:
    mov al, [si]
    mov bl, [minValueFound]
    add bl, al
    mov [sumOfElements + di], bl
    mov [sortedElements + di], bl
    inc si
    inc di
    dec cx
    jnz calculateSums
    mov bx, sortedElements
    mov cx, 8

mainLoop:
    mov si, 0
    mov byte [swapFlag], 0

    innerLoop:
        mov al, [bx + si]
        cmp al, [bx + si + 1]
        jae noSwap

        mov dl, [bx + si + 1]
        mov [bx + si], dl
        mov [bx + si + 1], al
        mov byte [swapFlag], 1

    noSwap:
        add si, 1

        cmp si, cx
        jne innerLoop
        cmp byte [swapFlag], 1
        je mainLoop

mov ax, 0x4c00
int 0x21