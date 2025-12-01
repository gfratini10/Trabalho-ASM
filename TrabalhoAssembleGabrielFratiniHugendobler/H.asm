; H
JMP inicio; pula pro inicio
vetorA: DB 11; vetorA[0]
	    DB 22; vetorA[1]
	    DB 33; vetorA[2]
enderA: DB 0; Armazena o endereço atual de A[i]

vetorB: DB 44; vetorB[0]
	    DB 55; vetorB[1]
	    DB 66; vetorB[2]
enderB: DB 0; Armazena o endereço atual de B[i]

vetorC: DB 0; vetorC[0]
	    DB 0; vetorC[1]
	    DB 0; vetorC[2]
enderC: DB 0; Armazena o endereço atual de C[i]

inicio:
	Mov D, 0; D = 0 (índice do vetor)
	MOV B, vetorA;  B recebe o endereço inicial de vetor A
	MOV [enderA], B; Salva o endereço em enderA
	
	MOV B, vetorB; B recebe o endereço inicial de vetor B
	MOV [enderB], B; Salva o endereço em enderB

	MOV B, vetorC; B recebe o endereço inicial de vetor C
	MOV [enderC], B; Salva o endereço em ender C

for_cond:
	CMP D, 3; Compara D com 3 (tamanho do vetor)
	JNC fim; Se D >= 3, fim do programa
	JMP loop; Caso contrário, executa o loop


loop:
	MOV B, [enderA]; B recebe o endereço atual de A[i]
	MOV A, [B]; A recebe o valor de A[i]

    MOv B, [enderB]; B recebe o endereço atual de B[i]
	MOV C, [B]; C recebe o valor de B[i]
	
    ADD A, C; A = A[i] + B[i]
    MOV B, [enderC]; B recebe o endereço atual de C[i]
    MOV [B], A; C[i] = A + B

	INC D; D++ (próximo elemento)
	
    MOV B, [enderA]; Atualiza ponteiro de A
	MOV [enderA], B; 
	
	
	MOV B, [enderB]; Atualiza ponteiro de B
	INC B; B++
	MOV [enderB], B; 

	
	MOV B, [enderC]; Atualiza ponteiro de C
	INC B; B++
	MOV [enderC], B; 

	JMP for_cond; Volta para verificar a condição do loop
fim:
	HLT