; C
; dados das Variáveis
varA: DB 4
varB: DB 2
varC: DB 0

inicio:
	MOV A, [varA]; carrega variavel A no registrador A
	ADD A, [varB]; A + = varB;
	MUL 2; multiplicacao por 2
	MOV [varC], A; guarda o resultado na varC
	HLT; fim do programa