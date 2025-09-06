section .text
global _my_sum

_my_sum:
    push ebp
    mov ebp, esp
    
    mov eax, [ebp+8]
    add eax, [ebp+12]
    
    pop ebp
    ret