bits 16
org 100h

mov ax, 0b800h
mov es, ax

mov di, 10

mov byte [es:di], 'A'
mov byte [es:di+1], 17h

int 21h
