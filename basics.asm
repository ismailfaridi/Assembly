; -------------------------------------------------------------------------------------
; # Syntax
; operation destination, source 
; operation destination 
; operation source 
; operation
; -------------------------------------------------------------------------------------

; $ Program to add three numbers using registers

; [org 0x0100]   ; giving directive to DOS to originate/start the next line of code at address 0x0100. 0x dentoes that value is hexadecimal.
    
;     mov ax, 5  ; load first number in ax (5 is hardcoded. It is Immediate Operand)
;     mov bx, 10 ; load second number in bx
;     add ax, bx ; accumulate sum in ax
;     mov bx, 15 ; load third number in bx
;     add ax, bx ; accumulate sum in ax (ax=ax+bx)

;     mov ax, 0x4c00 ; terminate program (exit)
;     int 0x21       ; interrupt (.. is what the OS should do for me)

; -------------------------------------------------------------------------------------
; # Data Declaration
; To declare a part of our program as holding data instead of instructions we need a couple of very basic but special assembler directives.

; 1. The first directive is “define byte” written as “db.”  It reserve byte.
; db somevalue

; 2. The other directive is “define word” or “dw” with the same syntax as “db” but reserving a whole word of 16 bits instead of a byte. 
; -------------------------------------------------------------------------------------

; $ Program to add three numbers using memory variables 
; [org 0x0100]

;     mov ax, [num1]  ; load first number in ax (num1 is memory operand)
;     mov bx, [num2]  ; load second number in bx
;     add ax, bx      ; accumulate sum in ax
;     mov bx, [num3]  ; load third number in bx
;     add ax, bx      ; accumulate sum in ax
;     mov [num4], ax  ; store sum in num4

;     mov ax, 0x4c00  ; terminate program 
;     int 0x21

; ; execution never comes at this line
; num1: dw 5  ; label (num1) is defined as a word (dw) {takes 2 bytes} and the assembler is requested to place 5 in that memory location.
; num2: dw 10
; num3: dw 15
; num4: dw 0


; $ Program to add three numbers accessed using a single label 
; As define word (dw) take 2 bytes i.e word, so we can move next memory location by incrementing by 2
; [org 0x0100]

;     mov ax, [num1]
;     mov bx, [num1+2] ; direct addressing
;     add ax, bx
;     mov bx, [num1+4]
;     add ax, bx
;     mov [num1+6], ax

;     mov ax, 0x4c00
;     int 0x21

; ; num1:
; ;     dw 5
; ;     dw 10
; ;     dw 15
; ;     dw 0
; num1: dw 5, 10, 15, 0 ; equivalent to above


; $ Program to add three numbers directly in memory 
; [org 0x0100]

;     mov ax, [num1]       ; load first number in ax
;     mov [num1+6], ax     ; store first number in result
;     mov ax, [num1+2]     ; load second number in ax
;     add [num1+6], ax     ; add second number to result
;     mov ax, [num1+4]     ; load third number in ax
;     add [num1+6], ax     ; add third number to result

;     mov ax, 0x4c00       ; terminate program
;     int 0x21

; num1: dw 5, 10, 15, 0

; ***************************************************************************
; mov [num1+6], [num1] ; ILLEGAL

; - None of the general operations of mov add, sub etc. allow moving data from memory to memory.
; - Only register to register, register to memory, memory to register, constant to memory, and constant to register operations are allowed.
; - The other register to constant, memory to constant, and memory to memory are all disallowed.
; - Only string instructions allow moving data from memory to memory.
; ***************************************************************************

; -------------------------------------------------------------------------------------
; # Size Mismatch Errors
; Size mismatch error simply means that the size (08-bit, 16-bit, 32-bit etc.) of both the operands in an instruction is not the same. For example, you want to move 16-bit data into an 08-bit register. It will not give you the results which you were expecting as you cannot store all 16-bits in 08-bits.

; mov word [num1], 5   (16 bit access ax)
; mov byte [num1], 5   (8 bit access al)

; Illegal move
; move ax, bl              ; size mismatch so give error
; mov [num1], [num1] ; mem to mem move error
; mov [num1], 5          ; 5 is byte or word? Ambiguous!
; mov byte[num1], 5   ; (solution) move 5 as a byte
; mov word[num1], 5  ; (solution) move 5 as a word
; -------------------------------------------------------------------------------------

; $ Program to add three numbers using byte variables 
; [org 0x0100]

;     ; Error: As we write like byte but accessing word, so AX contain word
;     ; mov ax, [num1]   ; ax is 16 bit, we are acessing as word
;     ; mov [num1+6], ax
;     ; mov ax, [num1+2]
;     ; add [num1+6], ax
;     ; mov ax, [num1+4]
;     ; add [num1+6], ax

;     ; Solution: [AX = AH | AL  (H→high, L→Low) 8 bit each]
;     mov al, [num1]      ; load first number in al
;     mov bl, [num1+1]    ; only one byte moving, bez byte
;     add al, bl
;     mov bl, [num1+2]
;     add al, bl
;     mov [num1+3], al

;     mov ax, 0x4c00      ; terminate program 
;     int 0x21

; ; Define Byte (db) directive resreve a byte space instead word
; num1: db 5, 10, 15, 0

; -------------------------------------------------------------------------------------
; # Register Indirect Addressing
; There are four registers in iAPX88 architecture that can hold address of data and they are BX, BP, SI, and DI.
; -------------------------------------------------------------------------------------

; $ Program to add three numbers using indirect addressing 
; [org 0x100] 
;     mov bx, num1 ; point bx to first number (bx contain address of num1)
;     mov ax, [bx] ; load first number 5 in ax (contents of memory location whose address is stored in bx)

;     add bx, 2    ; advance bx to second number (num1+2 == 10) address changing
;     add ax, [bx] ; add second number to ax

;     add bx, 2    ; advance bx to third number (num1+2 == 15)
;     add ax, [bx] ; add third number to ax 

;     add bx, 2    ; advance bx to result  (num1+2 == 0)
;     mov [bx], ax ; store sum at num1+6 

;     mov ax, 0x4c00 ; terminate program 
;     int 0x21
; num1: dw 5, 10, 15, 0


; $ Program to add ten numbers 
; [org 0x0100] 
;     mov bx, num1    ; point bx to first number 
;     mov cx, 10      ; load count of numbers in cx (to add 10 number)
;     mov ax, 0       ; initialize sum to zero 

; ; LOOP CONTROL
; ; l1 is code label
; l1: add ax, [bx]    ; add number to ax 
;     add bx, 2       ; advance bx to next number 
;     sub cx, 1       ; numbers to be added reduced (subtract 1 from cx)
;     jnz l1          ; if numbers remain add next (jump if not zero) (jump to location l1 if the zero flag is not set) [Zero Flag definition “the zero flag is set if the last mathematical or logical operation (sub cx, 1) has produced a zero in its destination (cx).”]

;     mov [total], ax ; write back sum in memory 

;     mov ax, 0x4c00 ; terminate program 
;     int 0x21

; ; label on data
; num1: dw 10, 20, 30, 40, 50, 10, 20, 30, 40, 50
; total: dw 0

; -------------------------------------------------------------------------------------
; # Register + Offset Addressing
; This form of access is of the register indirect family and is called base + offset or index + offset depending on whether BX or BP is used or SI or DI is used.
; -------------------------------------------------------------------------------------

; $ Program to add ten numbers using register(Base) + offset addressing
; [org 0x0100] 
;     mov bx, 0       ; (initialize array index to zero) 
;     mov cx, 10      ; load count of numbers in cx 
;     mov ax, 0       ; initialize sum to zero 

; l1: add ax, [num1+bx] ; add number to ax [num1 address+0, num1 address+2,...]
;     add bx, 2       ; advance bx to next index 
;     sub cx, 1       ; numbers to be added reduced 
;     jnz l1          ; if numbers remain add next 

;     mov [total], ax ; write back sum in memory 

;     mov ax, 0x4c00  ; terminate program 
;     int 0x21 
; num1: dw 10, 20, 30, 40, 50, 10, 20, 30, 40, 50
; total: dw 0

; -------------------------------------------------------------------------------------
; # Addressing Modes (7):
; Direct/Offset addressing    mov ax, [num1]    ; word move
;                             mov ah, [num1]    ; byte move
;                             mov byte[num1], 10
;                             mov word[num1], 10
; Register indirect           mov ax, [bx]
; Register indirect + offset  mov ax, [bx+num1] ; base+offset
;                             mov ax, [si+num1] ; index+offset
; Base + index                mov ax, [bx+si]
; Base + index + offset       mov ax, [bx+si+num1]
; -------------------------------------------------------------------------------------
; -------------------------------------------------------------------------------------
; # Segment Override Prefix
; Instruction         Opcode
; mov ax, [cs:bx]     2E8B07
; mov ax, [es:bx]     268B07
; mov ax, [ss:bx]     368B07
; mov ax, [bx]        8B07
; -------------------------------------------------------------------------------------

; # Conditional Jumps

; $ Program to add ten numbers without a separate counter 
; [org 0x0100]

;     mov bx, 0           ; initialize array index to zero 
;     mov ax, 0           ; initialize sum to zero 

; l1: add ax, [num1+bx]   ; base + offset addressing mode
;     add bx, 2           ; move two bytes due to word
;     cmp bx, 20          ; are we beyond the last index, it's address of 11th no. BX: [0000], 0002, 0004, 0006, 0008, 000A, 000C, 000E, 0010, 0012, [0014]
;     jne l1              ; Jump if not equal (JNE), Jump if not zero (JNZ)

;     mov [total], ax     ; write back sum in memory

;     mov ax, 0x4c00
;     int 0x21

; num1: dw 10, 20, 30, 40, 50, 10, 20, 30, 40, 50 
; total: dw 0


; # Unconditional Jump

; $ Program to add ten numbers without a separate counter 
; [org 0x0100]
;     jmp start ; unconditionally jump over data

; ; We can also add data above, but in debugger it totally diff. As .com file say first instruction in 0100 offset, and we put data there so that's why. In order to remove this we add this (jmp start) to above data to move to first executable instruction using jmp and label.
; num1:   dw 10, 20, 30, 40, 50, 10, 20, 30, 40, 50 
; total:  dw 0

; ; label to start instruction
; start:  mov bx, 0
;         mov ax, 0

; l1:     add ax, [num1+bx]
;         add bx, 2
;         cmp bx, 20
;         jne l1

;         mov [total], ax

;         mov ax, 0x4c00
;         int 0x21


; $ Sorting a list of ten numbers using bubble sort 
; [org 0x0100] 
;         jmp start ; unconditionally jump over data
; data: dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; swap: db 0

; start:  mov bx, 0               ; initialize array index to zero 
;         mov byte [swap], 0      ; rest swap flag to no swaps (0->noswap, 1->swap)

; loop1:  mov ax, [data+bx]       ; load number in ax
;         cmp ax, [data+bx+2]     ; compare with next number
;         jbe noswap              ; no swap if already in order (Jump if below or equal) (ax<=  --> bez if 2 element same)
    
;         ; swap code
;         mov dx, [data+bx+2]     ; load second element in dx 
;         mov [data+bx+2], ax     ; store first number in second 
;         mov [data+bx], dx       ; store second number in first 
;         mov byte [swap], 1      ; flag that a swap has been done 

; noswap: add bx, 2       ; advance bx to next index 
;         cmp bx, 18      ; are we at last index (18 point to 0 element in data)
;         jne loop1       ; if not compare next two (Jump if not equal)

;         cmp byte [swap], 1      ; check if a swap has been done 
;         je start                ; if yes make another pass (Jump if equal)

;         mov ax, 0x4c00
;         int 0x21

; [org 0x0100]
;         mov ax, 1
;         mov bl, 2

;         mov ax, bl
; mov ax, 0x4c00
; int 0x21

; -------------------------------------------------------------------------------------
; # Bit Manipulations
; [MUST] Book Page: 51-61
; -------------------------------------------------------------------------------------

; $ 4bit multiplication algorithm 
; Formulating the steps of the algorithm we get:
; • Shift the multiplier to the Right.
; • If CF=1 add the multiplicand to the result.
; • Shift the multiplicand to the Left.
; • Repeat the algorithm 4 times.

; [org 0x100]
;     jmp start 
 
; multiplicand: db 13 ; 4bit multiplicand (8bit space) 
; multiplier: db 5    ; 4bit multiplier
; result: db 0        ; 8bit result

; start:
;     mov cl, 4 ; initialize bit count to four (as we are doing 4 bit multiplication)
;     mov bl, [multiplicand]  ; load multiplicand in bl 
;     mov dl, [multiplier]    ; load multiplier in dl

; checkbit:
;     shr dl, 1   ; move right most bit in carry (Shift Logical Right)
;     jnc skip    ; skip addition if bit is zero (Jump if not carry)

;     add [result], bl ; accumulate result 
 
; skip:
;     shl bl, 1    ; shift multiplicand left (Shift Logical/Arithmetic Left)
;     dec cl       ; decrement bit count 
;     jnz checkbit ; repeat if bits left (Jump if not zero)

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ 16bit multiplication (Extended multiplication)
; [org 0x0100] 
;     jmp start

; multiplicand: dd 1300 ; 16bit multiplicand 32bit space (Define Double 'dd' 32-bit no)
; multiplier: dw 500    ; 16bit multiplier 
; result: dd 0          ; 32bit result

; start:
;     mov cl, 16 ; initialize bit count to 16 (as we are doing 16 bit multiplication)
;     mov dx, [multiplier] ; load multiplier in dx

; checkbit:
;     shr dx, 1 ; move right most bit in carry (Shift Logical Right)
;     jnc skip  ; skip addition if bit is zero (Jump if not carry)

;     mov ax, [multiplicand] 
;     add [result], ax ; add less significant word 
;     mov ax, [multiplicand+2] 
;     adc [result+2], ax ; add more significant word (add with carry 'ADC' | ADC AX, BX -> ax=cf+ax+bx)

; skip:
;     shl word [multiplicand], 1   ; Shift Logical/Arithmetic Left
;     rcl word [multiplicand+2], 1 ; shift multiplicand left (Rotate Through Carry Left)
;     dec cl       ; decrement bit count
;     jnz checkbit ; repeat if bits left (Jump if not zero)

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ 16bit multiplication using TEST for bit testing 
; [org 0x0100] 
;     jmp start 

; multiplicand: dd 1300 ; 16bit multiplicand 32bit space 
; multiplier: dw 500    ; 16bit multiplier 
; result: dd 0          ; 32bit result

; start:
;     mov cl, 16 ; initialize bit count to 16 
;     mov bx, 1 ; initialize bit mask

; checkbit:
;     test bx, [multiplier] ; test right most bit (TEST instruction and is a non-destructive AND operation. It doesn’t change the destination and only sets the flags according to the AND operation. By checking the flags, we can see if the desired bit was set or cleared)
;     jz skip ; skip addition if bit is zero 

;     mov ax, [multiplicand] 
;     add [result], ax ; add less significant word 
;     mov ax, [multiplicand+2] 
;     adc [result+2], ax ; add more significant word 

; skip:
;     shl word [multiplicand], 1 
;     rcl word [multiplicand+2], 1 ; shift multiplicand left 
;     shl bx, 1 ; shift mask towards next bit 
;     dec cl    ; decrement bit count 
;     jnz checkbit ; repeat if bits left

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------
; # Subroutines
; [MUST] Book Page: 63-

; Jump: Permanent Divergent
; Call: Temporary Divergent

; CALL, RET
; RET return from where we came, mean we come to next instruction where we call

; If you want to step over the subroutine, then when you are in CALL instruction press F2
; -------------------------------------------------------------------------------------

; $ bubble sort algorithm as a subroutine 
; [org 0x0100]

;     jmp start

; data: dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; swap: db 0

; bubblesort:
;     dec cx    ; last element not compared
;     shl cx, 1 ; turn into byte count (Shift Logical Left: *2)

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov byte [swap], 0 ; reset swap flag to no swaps

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order 
 
;     mov dx, [bx+si+2] ; load second element in dx 
;     mov [bx+si], dx ; store first number in second 
;     mov [bx+si+2], ax ; store second number in first 
;     mov byte [swap], 1 ; flag that a swap has been done

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two 
 
;     cmp byte [swap], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 
;     ret ; go back to where we came from [Returning back where we called]

; start:
;     mov bx, data    ; send start of array in bx 
;     mov cx, 10      ; send count of elements in cx 
;     call bubblesort ; [call our subroutine]

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ bubble sort subroutine called twice 
; [org 0x0100] 

;     jmp start

; data:   dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; data2:  dw 328, 329, 898, 8923, 8293, 2345, 10, 877, 355, 98 
;         dw 888, 533, 2000, 1020, 30, 200, 761, 167, 90, 5 
; swap: db 0

; bubblesort:
;     dec cx ; last element not compared 
;     shl cx, 1 ; turn into byte count

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov byte [swap], 0 ; reset swap flag to no swaps

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order 
 
;     mov dx, [bx+si+2] ; load second element in dx 
;     mov [bx+si], dx ; store first number in second 
;     mov [bx+si+2], ax ; store second number in first 
;     mov byte [swap], 1 ; flag that a swap has been done 

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two 
 
;     cmp byte [swap], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 
;     ret ; go back to where we came from 

; start:
;     mov bx, data ; send start of array in bx 
;     mov cx, 10 ; send count of elements in cx 
;     call bubblesort ; call our subroutine

;     mov bx, data2 ; send start of array in bx 
;     mov cx, 20 ; send count of elements in cx 
;     call bubblesort ; call our subroutine again 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------
; # Stack

; $ bubble sort subroutine using swap subroutine 
; [org 0x0100]

;     jmp start

; data:   dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; data2:  dw 328, 329, 898, 8923, 8293, 2345, 10, 877, 355, 98 
;         dw 888, 533, 2000, 1020, 30, 200, 761, 167, 90, 5 
; swapflag: db 0

; ; Subroutine
; swap:
;     mov ax, [bx+si] ; load first number in ax 
;     xchg ax, [bx+si+2] ; exchange with second number (source and destination swap. Limitation: one argument register and one argument register/memory) The instruction swaps its source and its destination operands however at most one of the operands could be in memory, so the other has to be loaded in a register. The instruction has reduced the code size by one instruction.
;     mov [bx+si], ax ; store second number in first 
;     ret ; go back to where we came from

; ; Subroutine
; bubblesort:
;     dec cx ; last element not compared 
;     shl cx, 1 ; turn into byte count

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov byte [swapflag], 0 ; reset swap flag to no swaps

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order 
;     call swap ; swaps two elements 
;     mov byte [swapflag], 1 ; flag that a swap has been done

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two 
 
;     cmp byte [swapflag], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 
;     ret ; go back to where we came from

; start:
;     mov bx, data ; send start of array in bx 
;     mov cx, 10 ; send count of elements in cx
;     call bubblesort ; call our subroutine 

;     mov bx, data2 ; send start of array in bx 
;     mov cx, 20 ; send count of elements in cx 
;     call bubblesort ; call our subroutine again 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ bubble sort and swap subroutines Saving and restoring registers 
; [org 0x0100] 
;     jmp start 

; data:   dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; data2:  dw 328, 329, 898, 8923, 8293, 2345, 10, 877, 355, 98 
;         dw 888, 533, 2000, 1020, 30, 200, 761, 167, 90, 5 
; swapflag: db 0 

; swap:
;     push ax ; save old value of ax [pushing ax value on stack]

;     mov ax, [bx+si] ; load first number in ax 
;     xchg ax, [bx+si+2] ; exchange with second number 
;     mov [bx+si], ax ; store second number in first 

;     pop ax ; restore old value of ax [poping value from stack]
;     ret ; go back to where we came from 

; bubblesort:
;     push ax ; save old value of ax 
;     push cx ; save old value of cx 
;     push si ; save old value of si 

;     dec cx ; last element not compared 
;     shl cx, 1 ; turn into byte count 

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov byte [swapflag], 0 ; reset swap flag to no swaps 

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order
;     call swap ; swaps two elements 
;     mov byte [swapflag], 1 ; flag that a swap has been done 

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two 
 
;     cmp byte [swapflag], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 

;     pop si ; restore old value of si 
;     pop cx ; restore old value of cx 
;     pop ax ; restore old value of ax 
;     ret ; go back to where we came from 

; start:
;     mov bx, data ; send start of array in bx 
;     mov cx, 10 ; send count of elements in cx 
;     call bubblesort ; call our subroutine 

;     mov bx, data2 ; send start of array in bx 
;     mov cx, 20 ; send count of elements in cx 
;     call bubblesort ; call our subroutine again 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ bubble sort subroutine taking parameters from stack 
; [org 0x0100] 
;     jmp start

; data:   dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; data2:  dw 328, 329, 898, 8923, 8293, 2345, 10, 877, 355, 98 
;         dw 888, 533, 2000, 1020, 30, 200, 761, 167, 90, 5 
; swapflag: db 0

; bubblesort:
;     push bp ; save old value of bp 
;     mov bp, sp ; make bp our reference point 

;     push ax ; save old value of ax 
;     push bx ; save old value of bx 
;     push cx ; save old value of cx 
;     push si ; save old value of si 

;     mov bx, [bp+6] ; load start of array in bx 
;     mov cx, [bp+4] ; load count of elements in cx 
;     dec cx ; last element not compared 
;     shl cx, 1 ; turn into byte count 

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov byte [swapflag], 0 ; reset swap flag to no swaps 

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order 

;     xchg ax, [bx+si+2] ; exchange ax with second number 
;     mov [bx+si], ax ; store second number in first 
;     mov byte [swapflag], 1 ; flag that a swap has been done 

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two
;     cmp byte [swapflag], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 

;     pop si ; restore old value of si 
;     pop cx ; restore old value of cx 
;     pop bx ; restore old value of bx 
;     pop ax ; restore old value of ax 
;     pop bp ; restore old value of bp 
;     ret 4  ; go back and remove two params (RET n -> After performing the operation of RET, it further increments the stack pointer by this number, i.e. SP is first incremented by two and then by n)

; start:
;     mov ax, data 
;     push ax ; place start of array on stack 
;     mov ax, 10 
;     push ax ; place element count on stack 
;     call bubblesort ; call our subroutine 

;     mov ax, data2 
;     push ax ; place start of array on stack 
;     mov ax, 20 
;     push ax ; place element count on stack 
;     call bubblesort ; call our subroutine again 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; $ bubble sort subroutine using a local variable 
; [org 0x0100] 
;     jmp start

; data:   dw 60, 55, 45, 50, 40, 35, 25, 30, 10, 0 
; data2:  dw 328, 329, 898, 8923, 8293, 2345, 10, 877, 355, 98 
;         dw 888, 533, 2000, 1020, 30, 200, 761, 167, 90, 5

; bubblesort:
;     push bp    ; save old value of bp 
;     mov bp, sp ; make bp our reference point 
;     sub sp, 2  ; make two byte space on stack 

;     push ax ; save old value of ax 
;     push bx ; save old value of bx 
;     push cx ; save old value of cx 
;     push si ; save old value of si 

;     mov bx, [bp+6] ; load start of array in bx 
;     mov cx, [bp+4] ; load count of elements in cx 
;     dec cx ; last element not compared 
;     shl cx, 1 ; turn into byte count 

; mainloop:
;     mov si, 0 ; initialize array index to zero 
;     mov word [bp-2], 0 ; reset swap flag to no swaps 

; innerloop:
;     mov ax, [bx+si] ; load number in ax 
;     cmp ax, [bx+si+2] ; compare with next number 
;     jbe noswap ; no swap if already in order 

;     xchg ax, [bx+si+2] ; exchange ax with second number 
;     mov [bx+si], ax ; store second number in first 
;     mov word [bp-2], 1 ; flag that a swap has been done 

; noswap:
;     add si, 2 ; advance si to next index 
;     cmp si, cx ; are we at last index 
;     jne innerloop ; if not compare next two 
 
;     cmp word [bp-2], 1 ; check if a swap has been done 
;     je mainloop ; if yes make another pass 

;     pop si ; restore old value of si 
;     pop cx ; restore old value of cx 
;     pop bx ; restore old value of bx 
;     pop ax ; restore old value of ax 
;     mov sp, bp ; remove space created on stack 
;     pop bp ; restore old value of bp 
;     ret 4 ; go back and remove two params 

; start:
;     mov ax, data 
;     push ax ; place start of array on stack 
;     mov ax, 10 
;     push ax ; place element count on stack 
;     call bubblesort ; call our subroutine 

;     mov ax, data2 
;     push ax ; place start of array on stack 
;     mov ax, 20 
;     push ax ; place element count on stack 
;     call bubblesort ; call our subroutine again 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------
; # Display Memory
; -------------------------------------------------------------------------------------

; $ clear the screen 
; [org 0x0100]

;     mov ax, 0xb800  ; load video base in ax 
;     mov es, ax      ; point es to video base 
;     mov di, 0 ; point di to top left column

; nextchar:
;     mov word [es:di], 0x0720 ; clear next char on screen (segment override)
;     add di, 2 ; move to next screen location 
;     cmp di, 4000 ; has the whole screen cleared 
;     jne nextchar ; if no clear next position

; mov ax, 0x4c00 ; terminate program 
; int 0x21 

; -------------------------------------------------------------------------------------

; $ hello world in assembly 
; [org 0x0100]
;     jmp start

; message: db 'hello world' ; string to be printed 
; length:  dw 11            ; length of the string

; ; subroutine to clear the screen 
; clrscr:
;     push es 
;     push ax 
;     push di

;     mov ax, 0xb800 
;     mov es, ax ; point es to video base 
;     mov di, 0 ; point di to top left column 

; nextloc:
;     mov word [es:di], 0x0720 ; clear next char on screen 
;     add di, 2 ; move to next screen location 
;     cmp di, 4000 ; has the whole screen cleared 
;     jne nextloc ; if no clear next position 

;     pop di 
;     pop ax 
;     pop es 
;     ret

; ; subroutine to print a string at top left of screen 
; ; takes address of string and its length as parameters 
; printstr:
;     push bp 
;     mov bp, sp 
;     push es 
;     push ax 
;     push cx 
;     push si 
;     push di 

;     mov ax, 0xb800 
;     mov es, ax ; point es to video base 
;     mov di, 0 ; point di to top left column 
;     mov si, [bp+6] ; point si to string 
;     mov cx, [bp+4] ; load length of string in cx 
;     mov ah, 0x07 ; normal attribute fixed in al 

; nextchar:
;     mov al, [si] ; load next char of string 
;     mov [es:di], ax ; show this char on screen 
;     add di, 2 ; move to next screen location 
;     add si, 1 ; move to next char in string 
;     loop nextchar ; repeat the operation cx times [combined-> (dec cx) (jnz nextchar)] 

;     pop di 
;     pop si 
;     pop cx 
;     pop ax 
;     pop es 
;     pop bp 
;     ret 4

; start:
;     call clrscr ; call the clrscr subroutine 

;     mov ax, message 
;     push ax ; push address of message 
;     push word [length] ; push message length 
;     call printstr ; call the printstr subroutine 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; $ Program to reverse the two numbers in registers
; [org 0x0100]

; jmp start

; ; Rerverse the two numbers
; reverse:
;     mov dx, ax
;     mov ax, bx
;     mov bx, dx
;     ret

; start:
;     mov ax, 5
;     mov bx, 6
;     call reverse

; mov ax, 0x4c00
; int 0x21

; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; $ push pop on the stack
; [org 0x0100]

; mov ax, 5
; mov bx, 6

; push ax
; push bx

; pop ax
; pop bx

; mov ax, 0x4c00
; int 0x21

; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; number printing algorithm 
; [org 0x0100] 
;     jmp start 
; ;;;;; COPY LINES 008-025 FROM EXAMPLE 6.2 (clrscr) ;;;;; 
; ; subroutine to print a number at top left of screen 
; ; takes the number to be printed as its parameter 
; printnum:    
;     push bp 
;     mov bp, sp 
;     push es 
;     push ax 
;     push bx 
;     push cx 
;     push dx 
;     push di 

;     mov ax, 0xb800 
;     mov es, ax ; point es to video base 
;     mov ax, [bp+4] ; load number in ax 
;     mov bx, 10 ; use base 10 for division 
;     mov cx, 0 ; initialize count of digits 

; nextdigit:
;     mov dx, 0 ; zero upper half of dividend 
;     div bx ; divide by 10 
;     add dl, 0x30 ; convert digit into ascii value 
;     push dx ; save ascii value on stack 
;     inc cx ; increment count of values 
;     cmp ax, 0 ; is the quotient zero 
;     jnz nextdigit ; if no divide it again 

;     mov di, 0 ; point di to top left column

; nextpos:    
;     pop dx ; remove a digit from the stack 
;     mov dh, 0x07 ; use normal attribute 
;     mov [es:di], dx ; print char on screen 
;     add di, 2 ; move to next screen location 
;     loop nextpos ; repeat for all digits on stack

;     pop di 
;     pop dx 
;     pop cx 
;     pop bx 
;     pop ax 
;     pop es 
;     pop bp 
;     ret 2 

; start:    
;     call clrscr ; call the clrscr subroutine 

;     mov ax, 4529 
;     push ax ; place number on stack 
;     call printnum ; call the printnum subroutine 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; -------------------------------------------------------------------------------------

; hello world at desired screen location 
; [org 0x0100] 
;     jmp start 
; message: db 'hello world' ; string to be printed 
; length: dw 11 ; length of the string 
; ;;;;; COPY LINES 008-025 FROM EXAMPLE 6.2 (clrscr) ;;;;; 
; ; subroutine to print a string at top left of screen 
; ; takes x position, y position, string attribute, address of string 
; ; and its length as parameters

; printstr:
;     push bp 
;     mov bp, sp
;     push es 
;     push ax 
;     push cx 
;     push si 
;     push di 

;     mov ax, 0xb800 
;     mov es, ax ; point es to video base 
;     mov al, 80 ; load al with columns per row 
;     mull byte [bp+10] ; multiply with y position 
;     add ax, [bp+12] ; add x position 
;     shl ax, 1 ; turn into byte offset 
;     mov dial ; point di to required location 
;     mov si, [bp+6] ; point si to string 
;     mov cx, [bp+4] ; load length of string in cx 
;     mov ah, [bp+8] ; load attribute in ah

; nextchar:
;     mov al, [si] ; load next char of string 
;     mov [es:di], ax ; show this char on screen 
;     add di, 2 ; move to next screen location
;     add si, 1 ; move to next char in string 
;     loop nextchar ; repeat the operation cx times 

;     pop di 
;     pop si 
;     pop cx 
;     pop ax 
;     pop es 
;     pop bp 
;     ret 10 

; start:
;     call clrscr ; call the clrscr subroutine 

;     mov ax, 30 
;     push ax ; push x position 
;     mov ax, 20 
;     push ax ; push y position 
;     mov ax, 1 ; blue on black attribute 
;     push ax ; push attribute 
;     mov ax, message 
;     push ax ; push address of message 
;     push word [length] ; push message length 
;     call printstr ; call the printstr subroutine 

; mov ax, 0x4c00 ; terminate program 
; int 0x21

; +++++++++++++++++++++++++++++++++++++++++++++++++++++++
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; Data Declaration
; [org 0x0100]

; jmp start

; num1: dw 1,2,3
; num2: dw 0
;     ;   dw 1
;     ;   dw 2

; start:
;     ; mov ax, [num1] ; mov 1 in ax [Direct addressing: memory cell accessed was fixed inside the instruction]
;     ; add [num2], ax

; There are four registers in iAPX88 architecture that can hold address of data and they are BX, BP, SI, and DI.
;     ; mov bx, num1 ; bx point to num1 [Register indirect addressing: address can be placed in a register so that it can be changed]
;     ; add word[num1], 2

;;  mov bx, num1 ; point bx to first number 
;;  mov ax, [bx] ; load first number in ax 
;;  add bx, 2 ; advance bx to second number 


;     mov ax, [num1]
;     mov bx, [num1+2]
;     add ax, bx

; mov ax, 0x4c00
; int 0x21

; mov [num1+6], [num1] ; ILLEGAL bez mem to mem move
; Only register to register, register to memory, memory to register, constant to memory, and constant to register operations are allowed. The other register to constant, memory to constant, and memory to memory are all disallowed. Only string instructions allow moving data from memory to memory.

; mov ax, [num1] ; ax tells that it has word operation
; mov al, [num1] ; ax tells that it has byte operation
; mov ax, bl ; Illegal
; Explicitly specify
; mov byte [num1], 5 
; mov word [num1], 5 

; REGISTER + OFFSET ADDRESSING:
; add ax, [num1+bx] ; base + offset
; add ax, [num1+si] ; index + offset
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

;  program to add ten numbers using register + offset addressing
; This form of access is of the register indirect family and is called base + offset or index + offset depending on whether BX or BP is used or SI or DI is used.
; [org 0x0100]

; mov bx, 0
; mov cx, 5
; mov ax, 0

; loop1:
; add ax, [data+bx]
; add bx, 2
; sub cx, 1
; jnz loop1

; mov [total], ax

; mov ax, 0x4c00
; int 0x21

; data: dw 1,2,3,4,5
; total: dw 0
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; Define Double 'dd' 32-bit number
; Add with carry 'ADC', three operand, third is implied operand i.e carry [ax=cf+ax+bx] (“ADC AX, BX.” Normal addition would have just added BX to AX, however ADC first adds the carry flag to AX and then adds BX to AX. Therefore the last carry is also included in the result)
; Subtract with borrows 'SBB' (Borrow in the name means the carry flag and is used just for clarity. Or we can say that the carry flag holds the carry for addition instructions and the borrow for subtraction instructions)

; dec cx
; sub sp, 2

; 16 bit *
; multiplier 16 bit
; multiplicand and result 32 bit


; Alternate to shifting and JC
; AND can be used to check whether particular bits of a number are set or not.
; However the AND operation destroys the destination mask, which might be needed later as well. Therefore Intel provided us with another instruction analogous to CMP, which is non-destructive subtraction. This is the TEST instruction and is a non-destructive AND operation. It doesn’t change the destination and only sets the flags according to the AND operation. By checking the flags, we can see if the desired bit was set or cleared.
; test bx, [multiplier] ; non destructive, only sets flags accordingly
; and bx, [multiplier] ; AND will change the destination so we using TEST
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++

; Jump: Permanent Divergent
; Call: Temporary Divergent, reusability of code, IP & SP register change. [SP decremeted by two (push word)]
; RET: return from where we came and need no explicit destination. Therefore RET takes no arguments. [RET Recover SP, means increment by 2 (pop word), then that address loaded into the IP. It also recover IP]
; CALL placed where to return on the stack for the RET instruction. The stack is automatically used with the CALL and RET instructions.
; straightforward way to passing parameter to subroutine is to use registers except IP & SP.

; stack works with word, so push and pop must be word not byte
; BP -> SS ||| peek/read/top the element without removing them

; Whenever an element is pushed on the stack SP is decremented by two as the 8088 stack works on word sized elements.
; With a pop the element at the top of the stack is copied into the pop operand and the top of stack is incremented afterwards.

; RET n ; After performing the operation of RET, it further increments the stack pointer by this number, i.e. SP is first incremented by two and then by n.

; RET FAR / The corresponding instruction RETF will pop the offset in the instruction pointer followed by popping the segment in the code segment register.

; Near calls are also called intra segment calls, while far calls are called inter-segment calls. There are also versions that are called indirect calls

; xchg ax, [bx+si+2] ; source and destination swap.
; limitation: one argument register and one argument register/memory
; It reduced the code size by one
; +++++++++++++++++++++++++++++++++++++++++++++++++++++++
; [org 0x0100]

; mov ax, [num1] ; memory 0500

; mov ax, 0x4c00
; int 0x21

; num1: dw 5


; [org 0x0100]

; mov al, -15
; sar al, 1 ;???-7 or F8??

; mov ax, 0x4c00
; int 0x21


; [org 0x0100]

; mov ax, 5
; mov bx, 5
; cmp ax, bx ; zf is set mean both are equal

; mov ax, 0x4c00
; int 0x21