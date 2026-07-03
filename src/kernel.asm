;===HAMSTEROS KERNEL===
[org 0x0000]
[bits 16]

[SEGMENT .text]
    mov ax, 0x0100                          ; kernel location
    mov ds, ax
    mov es, ax
    
    cli
    mov ss, ax                              ;stack segment
    mov sp, 0xFFFF                          ;stack pointer at 64k limit
    sti

    push dx
    push es
    xor ax, ax
    mov es, ax
    cli
    mov word [es:0x21*4], _int0x21; setup interrupt service
    mov [es:0x21*4+2], cs
    sti
    pop es
    pop dx

    mov ah,00h   ;Request video set mode
    mov al,12h   ;change to graphical mode! Woo!
    int 10h

    mov ah,0bh   ;Change colour request
    mov bh,00    ; background
    mov bl,01h   ; go blue
    int 10h

    mov ax,1001h ;Change border request
    mov bh,09h   ; go light blue
    int 10h
    

    mov si, strWelcomeMsg   ;load message
    mov al, 0x01            ;request sub-service 0x01
    int 0x21
    call _display_endl
    mov si, strMikeASoft  ;load message
    mov al, 0x01            ;request sub-service 0x01
    int 0x21
    call _display_endl
    
    
    
    ;***DRAW HAMSTER!***
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 10   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 11   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 11   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 11   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 11   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 12   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 12   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 12   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 12   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 12   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 12   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 12   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 13   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 13   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 13   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 13   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 13   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 13   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 14   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 14   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 14   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 14   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 14   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 14   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 15   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 15   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 16   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 17   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 17   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 18   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 19   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 20   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 21   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 21   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 22   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 23   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 24   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 25   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 26   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 26   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 27   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 28   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 574  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 575  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 620  ; X
    mov dx, 29   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 620  ; X
    mov dx, 30   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 31   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 620  ; X
    mov dx, 31   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 32   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 32   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 33   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 34   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 619  ; X
    mov dx, 35   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 36   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 36   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 37   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 618  ; X
    mov dx, 37   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 38   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 617  ; X
    mov dx, 38   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 39   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 616  ; X
    mov dx, 39   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 615  ; X
    mov dx, 40   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 613  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 614  ; X
    mov dx, 41   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 576  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 612  ; X
    mov dx, 42   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 43   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 563  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 579  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 44   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 562  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 580  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 45   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 581  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 46   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 564  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 582  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 583  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 47   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 565  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 584  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 585  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 586  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 48   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 566  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 49   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 49   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 50   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 567  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 51   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 611  ; X
    mov dx, 51   ; Y
    int 10h
    
    ;EDITING BEGINS HERE FOR FULL BODY IF WANTED

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 568  ; X
    mov dx, 52   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 52   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 52   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 52   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 52   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 569  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 53   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 53   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 570  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 573  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 54   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 571  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 572  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 608  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 609  ; X
    mov dx, 55   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 55   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 56   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 56   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 56   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 607  ; X
    mov dx, 56   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 610  ; X
    mov dx, 56   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 606  ; X
    mov dx, 57   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 577  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 578  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 605  ; X
    mov dx, 58   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 603  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 604  ; X
    mov dx, 59   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 587  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 60   ; Y
    int 10h

    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 601  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 602  ; X
    mov dx, 60   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 588  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 589  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 590  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 591  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 592  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 593  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 594  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 595  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 596  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 597  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 598  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 599  ; X
    mov dx, 61   ; Y
    int 10h
    
    mov ah, 0ch  ; Draw dot
    mov al, 1Eh   ; Colour - Yellow
    mov bh, 0    ; Page
    mov cx, 600  ; X
    mov dx, 61   ; Y
    int 10h

    call _display_endl
    mov si, strSNinit
    mov al,0x01
    int 0x21
    call _display_endl

    mov ah,00h      ;init port
    mov al,11100011B ; 8-bit, no parity, 1 stop bit, 1200 bps
    mov dx,00       ; com1
    int 14h

    mov si, strSNinitdone
    mov al,0x01
    int 0x21
    call _display_endl

    call _display_endl
    
    ;MOUSE INITALIZATION
    
    mov ax, 00h ;init mouse
    int 33h
    cmp ax,0000h
    jne _no_mouse
    mov si, mousefound
    mov al, 0x01
    int 0x21
    call _display_endl

;    stosb
;    mov al, 0x01
;    int 0x21
;    stosb
;    mov al, 0x01
;    int 0x21
    
    mov ax,01h ;show mouse
    int 33h

    
    jmp _mouse_done
    
    _no_mouse:
    mov si, nomouse
    mov al, 0x01
    int 0x21
    call _display_endl
    
    _mouse_done:
    call _display_endl
    
    call _shell             ;call the shell

    int 0x19                ; reboot
    

;***INTERRUPT HANDLING***
;* INT 21               *
;* -0x01 = Print        *
;************************

_int0x21:
    _int0x21_ser0x01:       ;service 0x01
    cmp al, 0x01            ;see if service 0x01 wanted
    jne _int0x21_ser0x02        ;goto next check (now it is end)
    
    _int0x21_ser0x01_start:
    lodsb                   ; load next character
    or  al, al              ; test for NUL character
    jz  _int0x21_ser0x01_end
    mov ah, 0x0E            ; BIOS teletype
    mov bh, 0x00            ; display page 0
    mov bl, 0x07            ; text attribute
    int 0x10                ; invoke BIOS
    jmp _int0x21_ser0x01_start
    _int0x21_ser0x01_end:
    jmp _int0x21_end

    
    _int0x21_ser0x02:       ;service 0x01
    cmp al, 0x02            ;see if service 0x01 wanted
    jne _int0x21_end        ;goto next check (now it is end)
    
    _int0x21_ser0x02_start:
    
    
    
    lodsb                   ; load next character
    or  al, al              ; test for NUL character
    jz  _int0x21_ser0x02_end
    mov ah, 01h ; Transmit
    mov dx, 00 ; COM1
    int 14h
    jmp _int0x21_ser0x02_start
    
    _int0x21_ser0x02_end:
    jmp _int0x21_end

    
    _int0x21_end:
    iret

    _shell:
        _shell_begin:
        ;move to next line
        call _display_endl

        ;display prompt
        call _display_prompt

        ;get user command
        call _get_command

        ;split command into components
        call _split_cmd

        ;check command & perform action

        ; empty command
        _cmd_none:
        mov si, strCmd0
        cmp BYTE [si], 0x00
        jne _cmd_ver;next command
        jmp _cmd_done

        ; display version
        _cmd_ver:
        mov si, strCmd0
        mov di, cmdVer
        mov cx, 4
        repe cmpsb
        jne _cmd_help ;next command

        call _display_endl
        mov si, strOsName ;display version
        mov al, 0x01
        int 0x21
        call _display_space
        mov si, txtVersion ;display version
        mov al, 0x01
        int 0x21
        call _display_space

        mov si, strMajorVer
        mov al, 0x01
        int 0x21
        mov si, strMinorVer
        mov al, 0x01
        int 0x21
        jmp _cmd_done
        
        ; show help stuff
        _cmd_help:
        mov si, strCmd0
        mov di, cmdHelp
        mov cx, 4
        repe cmpsb
        jne NEAR _cmd_list ;next command

        _help_commands:
        mov si, strCmd1
        mov di, HelpCommands
        mov cx, 4
        repe cmpsb
        jne _help_credits ;next help doc

        call _display_endl
        mov si, strHelpCommands1
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands2
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands3
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands4
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands5
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands6
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCommands7
        mov al, 0x01
        int 0x21
        call _display_endl
        call _display_endl

        jmp _cmd_done

        _help_credits:
        mov si, strCmd1
        mov di, HelpCredits
        mov cx, 4
        repe cmpsb
        jne _help_default ;next help doc

        call _display_endl
        mov si, strHelpCredits1
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCredits2
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCredits3
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCredits4
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelpCredits5
        mov al, 0x01
        int 0x21
        call _display_endl
        call _display_endl

        jmp _cmd_done

        _help_default:
        call _display_endl
        mov si, strHelp1
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelp2
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelp3
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelp4
        mov al, 0x01
        int 0x21
        call _display_endl
        mov si, strHelp5
        mov al, 0x01
        int 0x21
        call _display_endl
        call _display_endl

        jmp _cmd_done

        ; list directory contents
        _cmd_list:
        mov si, strCmd0
        mov di, cmdList
        mov cx, 4
        repe cmpsb
        jne NEAR _cmd_serialnet ;next command
        
        ; list directory contents
        _cmd_serialnet:
        mov si, strCmd0
        mov di, cmdSerialnet
        mov cx, 4
        repe cmpsb
        jne NEAR _cmd_snet ;next command

        call _display_endl
        mov si, strSNinit
        mov al,0x01
        int 0x21
        call _display_endl
        
        mov ah,00h      ;init port
        mov al,11100011B ; 8-bit, no parity, 1 stop bit, 1200 bps
        mov dx,00       ; com1
        int 14h
        
        mov si, strSNinitdone
        mov al,0x01
        int 0x21
        call _display_endl

        jmp _cmd_done
        
        _cmd_snet:
        mov si, strCmd0
        mov di, cmdSnet
        mov cx, 4
        repe cmpsb
        jne NEAR _cmd_exit ;next command
        
        mov si, strCmd1
        mov di, snSend
        mov cx, 4
        repe cmpsb
        jne NEAR _sn_help1
        
        mov si, strCmd2
        mov al, 0x02
        int 0x21
        call _display_endl
        mov si, strSNSent
        mov al, 0x01
        int 0x21
        mov si, strCmd2
        mov al, 0x01
        int 0x21
        call _display_endl
        
        jmp _cmd_done
        
        _sn_help1:
        call _display_endl
        mov si, strSNHelp1
        mov al, 0x01
        int 0x21
        
        jmp _cmd_done

        
        ; exit shell
        _cmd_exit:
        mov si, strCmd0
        mov di, cmdExit
        mov cx, 5
        repe cmpsb
        jne _cmd_unknown ;next command

        je _shell_end ;exit from shell

        _cmd_unknown:
        call _display_endl
        mov si, msgUnknownCmd ;unknown command
        mov al, 0x01
        int 0x21

        _cmd_done:

        ;call _display_endl
        jmp _shell_begin

        _shell_end:

        ret

        _get_command:
        ;initiate count
        mov BYTE [cmdChrCnt], 0x00
        mov di, strUserCmd

        _get_cmd_start:
        mov ah, 0x10;get character
        int 0x16

        cmp al, 0x00;check if extended key
        je _extended_key
        cmp al, 0xE0;check if new extended key
        je _extended_key

        cmp al, 0x08;check if backspace pressed
        je _backspace_key

        cmp al, 0x0D;check if Enter pressed
        je _enter_key

        mov bh, [cmdMaxLen];check if maxlen reached
        mov bl, [cmdChrCnt]
        cmp bh, bl
        je _get_cmd_start

        ;add char to buffer, display it and start again
        mov [di], al;add char to buffer
        inc di;increment buffer pointer
        inc BYTE [cmdChrCnt];inc count

        mov ah, 0x0E;display character
        mov bl, 0x07
        int 0x10
        jmp _get_cmd_start

        _extended_key:;extended key - do nothing now
        jmp _get_cmd_start

        _backspace_key:
        mov bh, 0x00;check if count = 0
        mov bl, [cmdChrCnt]
        cmp bh, bl
        je _get_cmd_start;yes, do nothing

        dec BYTE [cmdChrCnt];dec count
        dec di

        ;check if beginning of line
        mov ah, 0x03;read cursor position
        mov bh, 0x00
        int 0x10

        cmp dl, 0x00
        jne _move_back
        dec dh
        mov dl, 79
        mov ah, 0x02
        int 0x10

        mov ah, 0x09; display without moving cursor
        mov al, ' '
        mov bh, 0x00
        mov bl, 0x07
        mov cx, 1; times to display
        int 0x10
        jmp _get_cmd_start

        _move_back:
        mov ah, 0x0E; BIOS teletype acts on backspace!
        mov bh, 0x00
        mov bl, 0x07
        int 0x10
        mov ah, 0x09; display without moving cursor
        mov al, ' '
        mov bh, 0x00
        mov bl, 0x07
        mov cx, 1; times to display
        int 0x10
        jmp _get_cmd_start

        _enter_key:
        mov BYTE [di], 0x00
        ret

        _split_cmd:
        ;adjust si/di
        mov si, strUserCmd
        ;mov di, strCmd0

        ;move blanks
        _split_mb0_start:
        cmp BYTE [si], 0x20
        je _split_mb0_nb
        jmp _split_mb0_end

        _split_mb0_nb:
        inc si
        jmp _split_mb0_start

        _split_mb0_end:
        mov di, strCmd0

        _split_1_start:;get first string
        cmp BYTE [si], 0x20
        je _split_1_end
        cmp BYTE [si], 0x00
        je _split_1_end
        mov al, [si]
        mov [di], al
        inc si
        inc di
        jmp _split_1_start

        _split_1_end:
        mov BYTE [di], 0x00

        ;move blanks
        _split_mb1_start:
        cmp BYTE [si], 0x20
        je _split_mb1_nb
        jmp _split_mb1_end

        _split_mb1_nb:
        inc si
        jmp _split_mb1_start

        _split_mb1_end:
        mov di, strCmd1

        _split_2_start:;get second string
        cmp BYTE [si], 0x20
        je _split_2_end
        cmp BYTE [si], 0x00
        je _split_2_end
        mov al, [si]
        mov [di], al
        inc si
        inc di
        jmp _split_2_start

        _split_2_end:
        mov BYTE [di], 0x00

        ;move blanks
        _split_mb2_start:
        cmp BYTE [si], 0x20
        je _split_mb2_nb
        jmp _split_mb2_end

        _split_mb2_nb:
        inc si
        jmp _split_mb2_start

        _split_mb2_end:
        mov di, strCmd2

        _split_3_start:;get third string
        cmp BYTE [si], 0x20
        je _split_3_end
        cmp BYTE [si], 0x00
        je _split_3_end
        mov al, [si]
        mov [di], al
        inc si
        inc di
        jmp _split_3_start
        
        _split_3_end:
        mov BYTE [di], 0x00
        
        ;move blanks
        _split_mb3_start:
        cmp BYTE [si], 0x20
        je _split_mb3_nb
        jmp _split_mb3_end
        
        _split_mb3_nb:
        inc si
        jmp _split_mb3_start
        
        _split_mb3_end:
        mov di, strCmd3
        
        _split_4_start:;get fourth string
        cmp BYTE [si], 0x20
        je _split_4_end
        cmp BYTE [si], 0x00
        je _split_4_end
        mov al, [si]
        mov [di], al
        inc si
        inc di
        jmp _split_4_start
        
        _split_4_end:
        mov BYTE [di], 0x00
        
        ;move blanks
        _split_mb4_start:
        cmp BYTE [si], 0x20
        je _split_mb4_nb
        jmp _split_mb4_end
        
        _split_mb4_nb:
        inc si
        jmp _split_mb4_start
        
        _split_mb4_end:
        mov di, strCmd4
        
        _split_5_start:;get last string
        cmp BYTE [si], 0x20
        je _split_5_end
        cmp BYTE [si], 0x00
        je _split_5_end
        mov al, [si]
        mov [di], al
        inc si
        inc di
        jmp _split_5_start
        
        _split_5_end:
        mov BYTE [di], 0x00
        
        ret

        _display_space:
        mov ah, 0x0E                            ; BIOS teletype
        mov al, 0x20
        mov bh, 0x00                            ; display page 0
        mov bl, 0x07                            ; text attribute
        int 0x10                                ; invoke BIOS
        ret

        _display_endl:
        mov ah, 0x0E; BIOS teletype acts on newline!
        mov al, 0x0D
        mov bh, 0x00
        mov bl, 0x07
        int 0x10
        mov ah, 0x0E; BIOS teletype acts on linefeed!
        mov al, 0x0A
        mov bh, 0x00
        mov bl, 0x07
        int 0x10
        ret

        _display_prompt:
        mov si, strPrompt
        mov al, 0x01
        int 0x21
        ret

    
[SEGMENT .data]
    strWelcomeMsg   db  "HamsterOS Version 0.03! -- Now with 12 FAT Hamsters!", 0x00
    strMikeASoft   db  "Mike-A-Soft", 0x00

    strPrompt db "[Eek?] ", 0x00
    cmdMaxLen db 255 ;maximum length of commands

    strOsName db "HamsterOS", 0x00;OS details
    strMajorVer db "0", 0x00
    strMinorVer db ".03", 0x00

    strHelp1    db       "====================HELP :: TOPICS====================", 0x00
    strHelp2    db       "| Type help <topic> for more details on a topic:     |", 0x00
    strHelp3    db       "| commands - Show command list                       |", 0x00
    strHelp4    db       "| credits - Show HamsterOS credits                   |", 0x00
    strHelp5    db       "======================================================", 0x00
    
    strHelpCommands1 db  "===================HELP :: COMMANDS===================",0x00
    strHelpCommands2 db  "| help <topic> - Display help on a given topic       |",0x00
    strHelpCommands3 db  "| ver - Show HamsterOS version                       |",0x00
    strHelpCommands4 db  "| restart - Perform warm restart                     |",0x00
    strHelpCommands5 db  "| serialnet - Initialize Serial Network (COM1)       |",0x00
    strHelpCommands6 db  "| snet - Perform network command                     |",0x00
    strHelpCommands7 db  "======================================================",0x00
    
    strHelpCredits1 db   "===================HELP :: CREDITS====================",0x00
    strHelpCredits2 db   "| Michael Sheldon - Assembly Programming, Eating pot |",0x00
    strHelpCredits3 db   "|                   noodles.                         |",0x00
    strHelpCredits4 db   "| Mikael Nordfelth - Web design, general swedishness |",0x00
    strHelpCredits5 db   "======================================================",0x00

    cmdVer db "ver", 0x00 ;internal commands
    cmdExit db "restart", 0x00
    cmdHelp db "help", 0x00
    cmdList db "list", 0x00
    cmdSerialnet db "serialnet", 0x00
    cmdSnet db "snet", 0x00

    snSend db "send", 0x00
    
    HelpCommands db "commands", 0x00
    HelpCredits db "credits", 0x00
    
    strSNinit db "Initializing Serial Net...", 0x00
    strSNinitdone db "Initialized COM1 - 1200 bps, no parity, 1 stop bit, 8-bit length.", 0x00
    strSNSent db "Sent: ", 0x00
    strSNHelp1 db "Usage: snet <COMMAND> <MESSAGE>  -- Current commands are: send.", 0x00

    nomouse db "Could not initialize the hamster (mouse) :(", 0x00
    mousefound db "Yay! I've found a cute little hamster! (mouse) :D", 0x00
    mousebuttons db "Number of hamster (mouse) buttons: ", 0x00

    txtVersion db "version", 0x00 ;messages and other strings
    msgUnknownCmd db "Eek? Sorry! I don't understand :(", 0x00

[SEGMENT .bss]
    strUserCmd  resb    256 ;buffer for user commands
    cmdChrCnt   resb    1 ;count of characters
    strCmd0     resb    256 ;buffers for the command components
    strCmd1     resb    256
    strCmd2     resb    256
    strCmd3     resb    256
    strCmd4     resb    256
    
;===HAMSTER END===
