.text
.global __wrap___isoc23_strtol
.hidden __wrap___isoc23_strtol
__wrap___isoc23_strtol:
jmp strtol@PLT
.global __wrap___isoc23_strtoul
.hidden __wrap___isoc23_strtoul
__wrap___isoc23_strtoul:
jmp strtoul@PLT
.global __wrap___isoc23_strtoll
.hidden __wrap___isoc23_strtoll
__wrap___isoc23_strtoll:
jmp strtoll@PLT
.global __wrap___isoc23_strtoull
.hidden __wrap___isoc23_strtoull
__wrap___isoc23_strtoull:
jmp strtoull@PLT
.global __wrap___isoc23_sscanf
.hidden __wrap___isoc23_sscanf
__wrap___isoc23_sscanf:
jmp __isoc99_sscanf@PLT
.symver old_fmod, fmod@GLIBC_2.2.5
.global __wrap_fmod
.hidden __wrap_fmod
__wrap_fmod:
jmp old_fmod@PLT
.section .note.GNU-stack,"",@progbits
