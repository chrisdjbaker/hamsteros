;*****THIS FILE IS OUTDATED! BOOT.ASM AND KERNEL.ASM ARE NOW USED*****

[ORG 0x7C00]

[BITS 16]

jmp start ;Bios paramater block jumping

start:

push cs ;Put cs onto the stack
pop ds ;Take it out and put it into ds

mov ah,00h   ;Request video set mode
mov al,12h   ;change to graphical mode! Woo!
int 10h      

mov ah,0bh   ;Change colour request
mov bh,00    ; background
mov bl,01h   ; go blue
int 10h

mov ah,0bh   ;Change palette request
mov bh,0fh   ; foreground
mov bl,0eh   ; go yellow
int 10h

mov ax,1001h ;Change border request
mov bh,09h   ; go light blue
int 10h


;Display our details
mov si,hamos
call print
mov si,version
call print
mov si,newline
call print
mov si,devteam
call print
mov si,newline
call print
mov si,newline
call print
mov si,newline
call print

jmp command    ;Weee, lets give them a command prompt!


command:
mov si,clprompt
call print
cmdloop:
mov ah,0
int 16h		
mov ah,0eh ;AL is the ASCII and part AH is the SCAN CODE
int 10h
cmp al,0dh
jne cmdloop     ;If return hasn't been pressed repeat
mov si,newline
call print
call coms
jmp command


coms:
mov si,badcmd
call print
mov si,newline
call print
ret

print:            ;Print string routine.
mov ah,0eh				;Move 0 into ah so int 10 prints
printloop:			
lodsb			;move char from si to ax and incrememnt si position.
cmp al,00				;If al =0, then we've reached end of si
je endprint
int 10h					;Print contents of ax
jmp printloop
endprint:
ret						;Return

exit:
mov si,newline
call print
mov si,thanks
call print

;Strings
hamos db 'HamsterOS ',0
version db '0.01',0
devteam db 'Geek Productions Ltd.',0
newline db 0dh,0ah,0
thanks db 'Thank you for using HamsterOS!',0
clprompt db '[Eek?] ',0
badcmd db 'Eek? Sorry! I don`t understand :(',0