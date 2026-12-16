section .data
    byte_value      db  0x2A
    word_value      dw  0x1234
    dword_value     dd  0x12345678
    qword_value     dq  0x1122334455667788
    
    first_number    dq  125
    second_number   dq  8
    signed_number   dq  -37
    
    
  MULTIPLIER equ 3
    
section .bss
    stored_byte     resq 1
    stored_word     resq 1
    stored_dword    resq 1
    stored_qword    resq 1
    stored_first    resq 1
    stored_second   resq 1
    
    addition_result        resq 1
    subtraction_result     resq 1
    multiplication_result  resq 1
    division_quotient      resq 1
    division_remainder     resq 1
    signed_result          resq 1
    
section .text

global main

main:
    mov rbp, rsp; for correct debugging

    movzx rax, byte [byte_value]
    mov [stored_byte], rax
    
    movzx rax, word [word_value]
    mov [stored_word], rax

    mov eax, [dword_value]
    mov [stored_dword], rax
    
    mov rax, [qword_value]
    mov [stored_qword], rax
    
    mov rax, [first_number]
    mov [stored_first], rax
    
    mov rax, [second_number]
    mov [stored_second], rax
    
    
 ;Addition
   
   mov rax, [first_number]
   add rax, [second_number]
   mov [addition_result], rax
   
 ;Subtraction
   
   mov rax, [first_number]
   sub rax, [second_number]
   mov [subtraction_result], rax
   
 ;Multiplication
 
   mov rax, [first_number]
   imul rax, [second_number]
   mov [multiplication_result], rax
   
 ;Unsigned division
   mov rax, [first_number]
   xor rdx, rdx
   div qword [second_number]
   
   mov [division_quotient], rax
   mov [division_remainder], rdx
   
 ;Signed arithmetic
   mov rax, [signed_number]
   add rax, [second_number]
   mov [signed_result], rax
   
   
   xor eax, eax
   ret 
    
