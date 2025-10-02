;Anna downey
;adowney1
;This is where you collect user inputs and make calls to the other methods as requested by the user

; Define external functions
extern display ; Function to display messages
extern read    ; Function to read user input
extern free    ; Function to free memory
extern ceasar  ; Function for Caesar cipher encryption
extern decrypt ; Function for decryption

section .data
heart: db "<3",10 ; ASCII art for a heart
heart_len: equ $-heart

menu: db 10,"Encryption menu options:",10,"s - show current messages",10,"r - read new message",10,"c - caesar cipher",10,"f - frequency decrypt",10,"q - quit program",10,"enter option letter -> "
menu_len: equ $-menu

invalid_input: db "Invalid input, please try again!",10,10
invalid_input_len: equ $-invalid_input

close: db "Goodbye!",10
close_len: equ $-close

easter: db "love",10 ; Easter egg message
easter_len: equ $-easter

place: db "%s",10,0
easter_counter: db 1 ; Counter for the easter egg

; Array of messages to be displayed
message1: db "This is the original message.",0
message2: db "This is the original message.",0
message3: db "This is the original message.",0
message4: db "This is the original message.",0
message5: db "This is the original message.",0
message6: db "This is the original message.",0
message7: db "This is the original message.",0
message8: db "This is the original message.",0
message9: db "This is the original message.",0
message10: db "This is the original message.",0

loc: db "Enter string location : "
loc_len: equ $-loc
free_counter: dd 0
free_floor: dd 72 ; Memory allocation size for freeing the messages

section .bss
clear: resb 1     ; Buffer to clear input
input: resb 1     ; Buffer to store user input
mess: resq 10     ; Array to hold pointers to messages
ori: resd 1       ; Counter for the original message
current: resd 1   ; Counter for the current message being processed

section .text
global main
main:
    ; Initialize counters and message array
    mov dword[ori], 10
    mov dword[current], 1
    mov qword[mess], message1
    mov qword[mess+8], message2
    mov qword[mess+16], message3
    mov qword[mess+24], message4
    mov qword[mess+32], message5
    mov qword[mess+40], message6
    mov qword[mess+48], message7
    mov qword[mess+56], message8
    mov qword[mess+64], message9
    mov qword[mess+72], message10
    JMP menu_input ; Jump to the main menu loop

; Function to read input from the user
read_in:
    xor rax, rax
    mov rdi, mess
    mov rsi, [ori]
    mov rdx, [current]
    call read
    cmp rax, 1
    JE validate_read
    JMP menu_input

; Function to validate and process user input after reading a new message
validate_read:
    call decrement_original_rec
    call increment_current_rec
    JMP menu_input

; Recursive function to decrement the original message counter
decrement_original_rec:
    cmp dword [ori], 0
    JG decrement_original
    ret

; Decrement the original message counter
decrement_original:
    sub dword [ori], 1
    ret

; Recursive function to increment the current message counter
increment_current_rec:
    cmp dword [current], 10
    JB increment_current
    JE reset_current
    ret

; Increment the current message counter
increment_current:
    add dword [current], 1
    ret

; Reset the current message counter to 1
reset_current:
    mov dword [current], 1
    ret

; Function to display the menu options
menu_options:
    mov rax, 1
    mov rdi, 1
    mov rsi, menu
    mov rdx, menu_len
    syscall
    ret

; Function to get user input for the menu option
menu_input:
    call menu_options
    mov rax, 0 
    mov rdi, 0
    mov rsi, input
    mov rdx, 1
    syscall
    mov rax, 0 
    mov rdi, 0
    mov rsi, clear
    mov rdx, 1
    syscall
    cmp byte [clear], 0xa
    JNE clear_in
    JMP check_in

; Function to display an error message for invalid input
invalid_in:
    mov rax, 1 
    mov rdi, 1
    mov rsi, invalid_input
    mov rdx, invalid_input_len
    syscall
    JMP menu_input

; Function to display all stored messages
display_messages:
    mov rdi, mess
    call display
    xor rax, rax
    JMP menu_input

; Function to initiate decryption processes
decrypt_processes:
    mov rax, 1
    mov rdi, 1
    mov rsi, loc
    mov rdx, loc_len
    syscall 
    mov rax, 0 
    mov rdi, 0
    mov rsi, input
    mov rdx, 1
    syscall
    mov rax, 0 
    mov rdi, 0
    mov rsi, clear
    mov rdx, 1
    syscall
    cmp byte [clear], 0xa
    JNE clear_in
    call validate_loc
    call decrypt
    JMP menu_input

; Function to check the user input and execute corresponding actions
check_in:
    cmp byte [input], 83 ; 'S' or 's'
    JE display_messages
    cmp byte [input], 115
    JE display_messages
    cmp byte [input], 82 ; 'R' or 'r'
    JE read_in
    cmp byte [input], 114
    JE read_in
    cmp byte [input], 67 ; 'C' or 'c'
    JE caesar_cipher_processes
    cmp byte [input], 99
    JE caesar_cipher_processes
    cmp byte [input], 70 ; 'F' or 'f'
    JE decrypt_processes
    cmp byte [input], 102
    JE decrypt_processes
    cmp byte [input], 81 ; 'Q' or 'q'
    JE exit_processes
    cmp byte [input], 113
    JE exit_processes
    cmp byte [input], 122 ; 'Z' or 'z'
    JE easter_egg_one
    JMP invalid_in

; Function to handle the easter egg process
easter_egg_one:
    cmp byte[easter_counter], 4
    JB easter_egg_two
    mov byte[easter_counter], 1
    mov rax, 1 
    mov rdi, 1
    mov rsi, easter
    mov rdx, easter_len
    syscall
    mov rax, 1 
    mov rdi, 1
    mov rsi, heart
    mov rdx, heart_len
    syscall
    JMP menu_input

; Function to increment the easter egg counter
easter_egg_two:
    add byte[easter_counter], 1
    JMP invalid_in

; Function to clear user input buffer
clear_in:
    mov rax, 0 
    mov rdi, 0
    mov rsi, clear
    mov rdx, 1
    syscall

    cmp byte [clear], 0xa 
    JNE clear_in
    JMP invalid_in

; Function to initiate caesar cipher processes
caesar_cipher_processes:
    mov rax, 1
    mov rdi, 1
    mov rsi, loc
    mov rdx, loc_len
    syscall 
    mov rax, 0 
    mov rdi, 0
    mov rsi, input
    mov rdx, 1
    syscall
    mov rax, 0 
    mov rdi, 0
    mov rsi, clear
    mov rdx, 1
    syscall
    cmp byte [clear], 0xa
    JNE clear_in
    call validate_loc
    call ceasar
    JMP menu_input

; Function to check the location of the string to decrypt
validate_loc:
    cmp byte [input], 48 ; '0'
    JB invalid_in
    cmp byte [input], 57 ; '9'
    JA invalid_in
    xor r8, r8
    mov  r8b, byte [input]
    sub r8b, 48
    xor rax, rax
    mov rax, 8
    xor rdx, rdx
    mul r8b
    xor r8, r8
    xor rdi, rdi
    mov rdi, qword[mess+rax]
    xor rax, rax
    ret

; Function to exit the program
exit_processes:
    mov rax, 1
    mov rdi, 1
    mov rsi, close
    mov rdx, close_len
    syscall
    cmp dword [ori], 0
    JNE free_empty
    xor r9, r9
    mov r9, 0
    xor r11, r11
    mov r11, 72
    JMP free_this

; Function to free unfilled message array elements
free_empty:
    mov r8, 0
    mov r8d, 9
    sub r8d, dword[ori]
    mov rdi, 0
    mov rdx, 0
    mov rax, 0
    mov rax, 8
    mul r8
    mov dword[free_floor], eax
    xor r9, r9
    JMP free_this

; Function to free the message array
free_this:
    xor r9, r9
    mov r9d, dword[free_counter]
    cmp r9d, dword[free_floor]
    JG exit
    mov r10, 0
    mov r10, mess
    add r10, r9
    mov rdi,0
    mov rdi, qword[r10]
    xor rax, rax
    call free
    add dword[free_counter], 8
    xor r9, r9
    mov r9d, dword[free_counter]
    cmp r9d, dword[free_floor]
    JLE free_this
    JMP exit

exit:
    mov rax, 60 ; Exit syscall
    xor rdi, rdi
    syscall
