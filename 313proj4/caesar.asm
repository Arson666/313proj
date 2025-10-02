;Anna downey
;adowney1
;Implements the caesar cipher on a string from the array that the user picks and saves the changes made to the string

section .data
print_state: db "Enter shift value (0-25): "
print_state_len: equ $-print_state
str: db "%s",10,0
slash_n: db 10
mess_one: db "Current message:  "
mess_one_len: equ $-mess_one
mess_two: db "Caesar encryption:  "
mess_two_len: equ $-mess_two


section .bss 
ans: resb 3
dump: resb 1


section .text
global ceasar

ceasar:
    mov r12, rdi
    JMP get_val
    ret

get_val:
    ; Prompt user to enter shift value
    mov rax, 1 
    mov rdi, 1
    mov rsi, print_state
    mov rdx, print_state_len
    syscall

    ; Get user input
    mov rax, 0
    mov rdi, 0
    mov rsi, ans
    mov rdx, 3
    syscall

    ; Check if the user pressed Enter
    mov r8, rax
    cmp byte [ans], 0xa 
    JE get_val
    cmp byte [ans+r8-1], 0xa 
    JNE dump_value
    JMP validate
    ret

get_len:
    add r8, 1
    cmp byte[r12+r8], 0
    JNE get_len
    JMP print_ori
    ret

print_ori:
    ; Print "Current message: "
    mov rax, 1 
    mov rdi, 1
    mov rsi, mess_one
    mov rdx, mess_one_len
    syscall

    ; Print the original message
    mov rax, 1 
    mov rdi, 1
    mov rsi, r12
    mov rdx, r8
    syscall

    ; Print new line
    mov rax, 1 
    mov rdi, 1
    mov rsi, slash_n
    mov rdx, 1
    syscall

    xor r9, r9
    mov r9, r8 
    xor r11, r11
    mov r11b, 26 
    JMP encrypt_message
    ret

encrypt_message:
    sub r9, 1 
    CMP r9, 0
    JL exit_encrypt
    CMP byte [r12+r9], 65 
    JB encrypt_message
    CMP byte [r12+r9], 122 
    JA lower
    JMP upper
    ret

lower:
    CMP byte [r12+r9],97 
    JB encrypt_message 
    add byte [r12+r9], r10b 
    sub byte [r12+r9], 97 
    xor rdx,rdx
    xor rax, rax
    mov al, byte [r12+r9]
    div r11 ; divide by 26
    mov byte [r12+r9], dl 
    add byte [r12+r9], 97 
    JMP encrypt_message
    ret

upper:
    add byte [r12+r9], r10b 
    sub byte [r12+r9], 65 
    xor rdx,rdx
    xor rax, rax
    mov al, byte [r12+r9]
    div r11
    mov byte [r12+r9], dl 
    add byte [r12+r9], 65 
    JMP encrypt_message
    ret

dump_value:
    mov rax, 0 
    mov rdi, 0
    mov rsi, dump
    mov rdx, 1
    syscall

    cmp byte [dump], 0xa 
    JNE dump_value
    JMP get_val
    ret

validate:
    xor r10, r10
    xor r11, r11
    mov r11, 10
    mov r9, r8
    sub r9, 1
    cmp r9, 2
    JNE validate_single
    cmp byte [ans], 48 
    JB get_val
    cmp byte [ans], 50 
    JE validate_double
    JA get_val
    cmp byte [ans+1], 48 
    JB get_val
    cmp byte [ans+1], 57
    JA get_val
    add r10b, byte [ans+1]
    sub r10b, 48 
    xor rax, rax
    xor rdx, rdx
    mov al, byte [ans] 
    sub al, 48
    mul r11
    add r10b, al 
    xor r8, r8
    JMP get_len
    ret

validate_single:
    cmp byte [ans], 48
    JB get_val
    cmp byte [ans], 57
    JA get_val
    add r10b, byte [ans]
    sub r10b, 48 
    xor r8, r8
    JMP get_len
    ret

validate_double:
    cmp byte [ans+1], 48 
    JB get_val
    cmp byte [ans+1], 53 
    JA get_val
    add r10b, byte [ans+1]
    sub r10b, 48 
    xor rax, rax
    xor rdx, rdx
    mov al, byte [ans] 
    sub al, 48
    mul r11
    add r10b, al 
    xor r8, r8
    JMP get_len
    ret

exit_encrypt:
    ; Print "Caesar encryption: "
    mov rax, 1 
    mov rdi, 1
    mov rsi, mess_two
    mov rdx, mess_two_len
    syscall

    ; Print the encrypted message
    mov rax, 1 
    mov rdi, 1
    mov rsi, r12
    mov rdx, r8
    syscall

    ; Print new line
    mov rax, 1 
    mov rdi, 1
    mov rsi, slash_n
    mov rdx, 1
    syscall
    ret
