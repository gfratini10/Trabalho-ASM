; E
; dados das VariáveisDados
MOV A, 4
MOV B,2
MOV C, 0
MOV D, 0

inicio:
    CMP D, 5 ;compara se o D é maior que 5
    JNC fim ; se D for maior ou iguala a 5
    JMP while ; pula pro while

while:
    ADD A, B; A = A + B = 6, soma os valores
    ADD C, A; C += 6, acumula em C
    INC D; D++ incrimenta o contador
    JMP inicio; volta pro inicio da verificacao

fim:

    HLT; fim do programa