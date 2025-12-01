; F
; dados das variáveis
MOV A, 4
MOV B, 2
MOV C, 0
MOV D, 0
        
inicio:    
    CMP D, 5 ; compara o D com 5
    JNC fim ; Se D >= 5, pula para o fim
	JMP for ; caso contrario pula pro for

for:
	MOV A, 4
	MOV B, 2
    ADD A, B ; A = A + B
    ADD C, A ; C += A soma do valor de A em C 
    INC D; incrimenta
    JMP inicio; volta pro inicio

fim:
    HLT; fim do programa