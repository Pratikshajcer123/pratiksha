	AREA ZEROSONES, CODE, READONLY
	ENTRY ; 
	EXPORT __main ; 

__main ; 

	MOV r5, #2 ; 
	MOV r0, #0 ; 
	MOV r1, #0 ; 
	LDR r2, VALUE1 ; 
SECOND MOV r3, #32 ; 
NEXT MOVS r2, r2, ROR #1 ; 
	BLO ZERO ; 
	ADD r1, r1, #1 ; 
	B LAST ; 

ZERO ADD r0, r0, #1 ; 
LAST SUBS r3, r3, #1 ; 
	BNE NEXT ; 
	LDR r2, VALUE2 ; 
	SUBS r5, r5, #1 ; 



	BNE SECOND ; 
STOP B STOP ; 

	NOP ; No operation
VALUE1 DCD 0xABCD1234 ; 
VALUE2 DCD 0xFFFFFFFF ; 

	END ; 