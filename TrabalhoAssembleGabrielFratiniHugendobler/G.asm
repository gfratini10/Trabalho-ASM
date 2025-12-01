;G
; dados das variáveis
MOV A, 0
MOV B, 0
MOV C, 0
MOV D, 0

inicio:
    CMP D, 10; Verifica se D < 10
    JNC fim; Se D >= 10, pula para o fim
    JMP if; caso contrario pula pro if

if: 
    CMP D, 5; Compara D com 5
    JNC else; Se D >= 5, vai para o else
    JMP if_A; Caso contrário, vai para o if_A

if_A:
    INC A; Incrementa A 
    JMP soma; pula para soma

else:
    INC B; Incrementa B
    JMP soma; pula para soma

soma:
    ADD C, B; Soma o valor de B em C (C = C + B)
    ADD C, A; Soma o valor de A em C (C = C + A)
    INC D; incrementa D
    JMP inicio; Volta para o início para nova verificação

fim:
    HLT; fim do programa