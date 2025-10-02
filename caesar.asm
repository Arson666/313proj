;;Anna Downey and Salma Negmeldin
;;adowney1, snegmel1
;;For this code implements a
;;very basic encryption scheme known as a caesar cipher.
;;The caesar cipher involves shifting every letter in the given 
;;string by a given number in the alphabet


section .data
    shifter db "Enter a shift value between -25 and 25 (included): ", 0
    shift_size equ $ - shifter
    string db "Enter a string greater than 8 characters: ", 0
    string_size equ $ - string
    shift_error db "Enter a shift value between -25 and 25 (included): ", 0
    shift_error_size equ $ - shift_error
    string_error db "Enter a string greater than 8 characters: ", 0
    string_error_size equ $ - string_error
    original db "Current message: ", 0
    original_size equ $ - original
    edited db "Edited message: ", 0
    edited_size equ $ - edited
    newline db 10, 0

section .bss
    shift resb 1
    input_string resb 256
    stored_string resb 256 ; Buffer to store the input string

section .text
    global main

main:
    ;; Print prompt for shift value
print_shift:
    mov rax, 1
    mov rdi, 1
    mov rsi, shifter
    mov rdx, shift_size
    syscall

    ;; Read shift value from user
read_shift:
    mov rax, 0
    mov rdi, 0
    mov rsi, shift
    mov rdx, 3
    syscall

    ;; Convert shift value from ASCII to integer
    xor rbx, rbx
    mov bl, byte [shift]
    sub bl, '0'
    cmp bl, -25
    jl invalid_shift
    cmp bl, 25
    jg invalid_shift

    ;; Print prompt for string
print_string:
    mov rax, 1
    mov rdi, 1
    mov rsi, string
    mov rdx, string_size
    syscall

    ;; Read input string
read_string:
    mov rax, 0
    mov rdi, 0
    mov rsi, input_string
    mov rdx, 256
    syscall

    ;; Store the input string into the stored_string buffer
    mov rdi, input_string
    mov rsi, stored_string
    call copy_string

    ;; Check if string length is greater than 8
    mov rsi, 0
count_length:
    cmp byte [input_string + rsi], 0
    je check_length
    inc rsi
    jmp count_length
check_length:
    cmp rsi, 8
    jle invalid_string

    ;; Encrypt the message using the Caesar cipher
encrypt_message:
    mov rsi, 0
loop:
    cmp byte [input_string + rsi], 0
    je end_loop
    cmp byte [input_string + rsi], 'a'
    jb not_lowercase
    cmp byte [input_string + rsi], 'z'
    ja not_lowercase
    add byte [input_string + rsi], bl
    cmp byte [input_string + rsi], 'z'
    jbe continue
    sub byte [input_string + rsi], 26
    jmp continue
not_lowercase:
    cmp byte [input_string + rsi], 'A'
    jb continue
    cmp byte [input_string + rsi], 'Z'
    ja continue
    add byte [input_string + rsi], bl
    cmp byte [input_string + rsi], 'Z'
    jbe continue
    sub byte [input_string + rsi], 26
continue:
    inc rsi
    jmp loop

end_loop:
    ;; Print the original message
    mov rax, 1
    mov rdi, 1
    mov rsi, original
    mov rdx, original_size
    syscall

    ;; Print the original message
    mov rax, 1
    mov rdi, 1
    mov rsi, stored_string
    mov rdx, 256
    syscall

    ;; Print the edited message
    mov rax, 1
    mov rdi, 1
    mov rsi, edited
    mov rdx, edited_size
    syscall

    ;; Print the edited message
    mov rax, 1
    mov rdi, 1
    mov rsi, input_string
    mov rdx, 256
    syscall

exit_program:
    ;; Exit the program
    mov rax, 60
    xor rdi, rdi
    syscall

invalid_shift:
    ;; Print error message for invalid shift value
    mov rax, 1
    mov rdi, 1
    mov rsi, shift_error
    mov rdx, shift_error_size
    syscall
    jmp print_shift

invalid_string:
    ;; Print error message
    mov rax, 1
    mov rdi, 1
    mov rsi, string_error
    mov rdx, string_error_size
    syscall
    jmp print_string

copy_string:
    ;; Copy a null-terminated string from source to destination
    ;; Arguments: rdi = source address, rsi = destination address
    ;; Clobbers: rcx, rdx

    mov rcx, 0  ; Initialize counter

.copy_loop:
    mov dl, byte [rdi + rcx]  ; Copy byte from source
    mov byte [rsi + rcx], dl  ; Store byte to destination
    inc rcx                   ; Increment counter
    cmp dl, 0                 ; Check if null terminator
    jne .copy_loop            ; If not, continue copying

    ret

