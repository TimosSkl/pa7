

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

; read(a)
GETI t0
SW t0, -4(fp)

; read(b)
GETI t1
SW t1, -8(fp)

LW t0, -4(fp)
LW t1, -8(fp)

BGT t0, t1, greater

BEQ t0, t1, equal


LA t2, 0x10000000
PUTS t2
J finish

equal:
LA t2, 0x10000004
PUTS t2
J finish


greater:
LA t2, 0x10000008
PUTS t2


finish:

MV sp, fp
LW fp, 0(fp)
RET



.section .strings
0x10000000 "a is less than b\n"
0x10000004 "a is equal than b\n"
0x10000008 "a is greater than b\n"
