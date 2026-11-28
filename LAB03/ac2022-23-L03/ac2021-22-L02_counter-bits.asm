; *********************************************************************
; *
; * FC - UAN
; *
; *********************************************************************

; *********************************************************************
; *
; * Modulo: 	ac2021-22-L02_bits-counter.asm
; * Description : Contagem de bits a 1
; *
; * Nota : 	Lab 3   
; *********************************************************************
valor	EQU 6AC5H		; valor cujos bits a 1 vao ser contados
begin:	MOV	R1, valor	; inicializa registo com o valor a analizar
		MOV	R2, 0		; inicializa contador de numero de bits=1
addOne:	ADD R1, 0		; isto eh soh para actualizar os bits de estados
		JZ fim			; se o valor ja eh zero, nao ha mais bits a 1 para analizar
		SHR R1, 1		; retira o bit de menor peso do valor e coloca-o no bit C
		mov R3, 0		; ADDC nao suporta contantes
		addc R2,R3		; se este bit for 1
		jmp addOne		; vai analisar o proximo bit
fim:	jmp fim			; acabou. Em R2 esta o numero de bits=1		

