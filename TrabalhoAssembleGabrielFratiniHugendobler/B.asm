; B
; dados das Variáveis
varA: DB 4
varB: DB 2
varC: DB 0

inicio:
	MOV A, [varA]; carrega a variavel A no registrador A
	SUB A, [varB]; A = (varA - varB)
	MOV [varC], A; guarda o resultado na variavel C
	HLT; final do programa