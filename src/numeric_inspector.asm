section .data
    byte_value      db  0x2A                   
    word_value      dw  0x1234                  
    dword_value     dd  0x12345678              
    qword_value     dq  0x1122334455667788    
    
    first_number    dq  125                     
    second_number   dq  8                       
    signed_number   dq  -37                    

    MULTIPLIER      equ 3

section .bss

    saved_byte      resq 1                      
    saved_word      resq 1
    saved_dword     resq 1
    saved_qword     resq 1
    saved_first     resq 1
    saved_second    resq 1

    res_add         resq 1                   
    res_sub         resq 1                   
    res_mul         resq 1                      
    res_div_quot    resq 1                      
    res_div_rem     resq 1                      
    res_signed_add  resq 1                      

section .text
    global main

main:
    mov rbp, rsp                                

    ; ==========================================================
    ; Part B, Task 1
    ; ==========================================================
    movzx rax, byte [byte_value]                
    movzx rbx, word [word_value]                
    mov   ecx, dword [dword_value]              
    
    mov   rdx, qword [qword_value]           
    mov   rsi, qword [first_number]           
    mov   rdi, qword [second_number]          

    ; ==========================================================
    ; Part B, Task 2
    ; ==========================================================
    mov   [saved_byte], rax
    mov   [saved_word], rbx
    mov   [saved_dword], rcx
    mov   [saved_qword], rdx
    mov   [saved_first], rsi
    mov   [saved_second], rdi

    ; ==========================================================
    ; Part C
    ; ==========================================================

    mov   rax, [first_number]
    add   rax, [second_number]
    mov   [res_add], rax

    mov   rax, [first_number]
    sub   rax, [second_number]
    mov   [res_sub], rax

    mov   rax, [first_number]
    imul  rax, [second_number]
    mov   [res_mul], rax

    xor   rdx, rdx                              
    mov   rax, [first_number]                  
    mov   rcx, [second_number]                 
    div   rcx                                   
    mov   [res_div_quot], rax                  
    mov   [res_div_rem], rdx                    

   
    mov   rax, [signed_number]                  
    add   rax, [second_number]                  
    mov   [res_signed_add], rax                 

done:
    xor   rax, rax                             
    ret
