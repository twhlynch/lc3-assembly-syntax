; labels
LABEL: ; with colon
label:
_label:
Label:
LABEL ; no colon
label
_label
Label
LABEL     : ; spaces before colon
label     :
_label    :
Label     :
br label ; using labels
brnzp LABEL
jsr Label

; registers
add R0, R1, R2
add r3, r4, r5
add R6, R7, r8

; instructions
BR BRn BRz BRp BRnz BRnp BRzp BRnzp
JMP RET JSR JSRR RTI
br brn brz brp brnz brnp brzp brnzp
jmp ret jsr jsrr rti
brznp ; not valid

; traps
trap 0x25
trap x25
getc
out
puts
in
halt

; elci
CHAT
getp
setp
getb
setb
geth

; arithmetic
add r0, r0, #1
add r1, r1, #-1
and r2, r2, #15
not r3, r3

; storage
ld r0, value
ldr r1, r2, #3
ldi r2, ptr
st r3, value
str r4, r5, #-2
sti r6, ptr
lea r7, string

; numbers
add r0, r0, #10  ; decimal
add r0, r0, #-10 ; negative decimal
add r0, r0, -#0  ; weird placement
ld r1, x3000 ; hex
ld r2, 0x3000
ld r3, xFfFf ; -1
add r0, r0, #-9999 ; invalid
add r0, r0, xzzzz

; strings
.STRINGZ "hello, world!"
.STRINGZ ""
.STRINGZ "string with spaces"
.STRINGZ "line\nbreak"
.STRINGZ "quote: \" inside"
.STRINGZ "backslash: \" ; string?
.STRINGZ "mixed: \"\n"
.STRINGZ "unclosed string
.STRINGZ "escaped quote at end ""
.STRINGZ "double escape \\"
" ; dont break rest file

; pseudoops
.ORIG x3000
.FILL #123
.FILL xABCD
.BLKW #10
.STRINGZ "string"
.END

; other
ADD R0,R1 R2
ADD   R0 ,  R1 ,R2
INLINE: ADD R0, R0, #1
