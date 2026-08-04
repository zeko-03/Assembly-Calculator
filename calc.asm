.model small
.stack 100h

.data
msg1 db 0Dh,0Ah,'Enter first number: $'
msg2 db 0Dh,0Ah,'Enter second number: $'
menuText db 0Dh,0Ah,'1. Addition',0Dh,0Ah,'2. Subtraction',0Dh,0Ah,'3. Multiplication',0Dh,0Ah,'4. Division',0Dh,0Ah,'Choose operation (1-4): $'
msg3 db 0Dh, 0Ah, 'Result = $'
msg4 db 0Dh, 0Ah, 'Division by zero error!$'
msgAgain db 0Dh, 0Ah, 'Do you want another operation? (y/n): $', 0Dh, 0Ah
inputStr db 5 dup(?)
againInput db ?

num1 dw ?
num2 dw ?

.code
main:
    mov ax, @data
    mov ds, ax

StartOver:
    lea dx, msg1
    mov ah, 09h
    int 21h

    lea si, inputStr
    call ReadNumber
    lea si, inputStr
    call StringToNumber
    mov num1, bx   ; store first number

    lea dx, msg2
    mov ah, 09h
    int 21h

    lea si, inputStr
    call ReadNumber
    lea si, inputStr
    call StringToNumber
    mov num2, bx   ; store second number

    lea dx, menuText
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    sub al, '0' ;ASCII T Number
    mov bl, al

    lea dx, msg3
    mov ah, 09h
    int 21h

    cmp bl, 1
    je ADDITION
    cmp bl, 2
    je SUBTRACTION
    cmp bl, 3
    je MULTIPLICATION
    cmp bl, 4
    je DIVISION
    jmp AskAgain

ADDITION:
    mov ax, num1
    add ax, num2
    call PrintNumber
    jmp AskAgain

SUBTRACTION:
    mov ax, num1
    sub ax, num2
    call PrintNumber
    jmp AskAgain

MULTIPLICATION:
    mov ax, num1
    mov bx, num2
    mul bx
    call PrintNumber
    jmp AskAgain

DIVISION:
    mov ax, num1
    mov bx, num2
    cmp bx, 0
    je DivisionByZero
    xor dx, dx
    div bx
    call PrintNumber
    jmp AskAgain

DivisionByZero:
    lea dx, msg4
    mov ah, 09h
    int 21h
    jmp AskAgain

AskAgain:
    lea dx, msgAgain
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    mov againInput, al
    cmp al, 'y'
    jne check_Y
    jmp StartOver

    check_Y:
    cmp al, 'Y'
    jne ExitProgram
    jmp StartOver

ExitProgram:
    mov ah, 4Ch
    int 21h

    ; === Subroutines ===

ReadNumber proc
    mov cx, 0
.ReadChar:
    mov ah, 01h
    int 21h
    cmp al, 0Dh
    je .DoneRead
    mov [si], al
    inc si
    inc cx
    jmp .ReadChar
.DoneRead:
    mov [si], 0
    ret
ReadNumber endp

StringToNumber proc
    xor ax, ax
    xor bx, bx
.loop:
    mov bl, [si]
    cmp bl, 0
    je .done
    sub bl, '0'
    mov cx, ax
    mov ax, 10
    mul cx
    add ax, bx
    inc si
    jmp .loop
.done:
    mov bx, ax
    ret
StringToNumber endp

PrintNumber proc
    mov bx, 10
    xor cx, cx
.next:
    xor dx, dx
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne .next
.printLoop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop .printLoop
    ret
PrintNumber endp

end main
