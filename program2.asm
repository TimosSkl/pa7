

.section .text
MV fp, sp
JR func_main
HALT

func_main:
SW fp, 0(sp)
MV fp, sp
ADDI sp, sp, -4

; Allocate space for local variables
ADDI sp, sp, -4 
ADDI sp, sp, -4


LI t0, 0
SW t0, -4(fp)

LI t0, 0
SW t0, -8(fp)


prompt:

LW t0, -4(fp)
LI t1, 0
BGT t0, t1, collatz
LA t1, 0x10000000
PUTS t1
GETI t0
SW t0, -4(fp)
J prompt

collatz:

LW t0, -4(fp)
LI t1, 1
BLE t0, t1, done

LW t0, -4(fp)
PUTI t0

LW t0, -4(fp)
SRLI t1, t0, 1
SLLI t1, t1, 1
SUB t2, t0, t1


LI t3, 0
BEQ t2, t3, even 

LW t0, -4(fp)
LI t1, 3
MUL t0, t0, t1
ADDI t0, t0, 1
SW t0, -4(fp)

LW t0, -8(fp)
ADDI t0, t0, 1
SW t0, -8(fp)
J collatz

even:

LW t0, -4(fp)
SRLI t0, t0, 1
SW t0, -4(fp)

LW t0, -8(fp)
ADDI t0, t0, 1
SW t0, -8(fp)
J collatz

done:

LW t0, -4(fp)
PUTI t0

LW t0, -8(fp)
PUTI t0


MV sp, fp
LW fp, 0(fp)
RET



.section .strings
0x10000000 "Please enter a positive value for n\n"
