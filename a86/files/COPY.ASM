mov ax, 0B800H
mov es, ax 

mov si, 0
mov di, 800

mov b[es:si], 'H'
mov al, b[es:si]
mov b[es:di], al

int 20h

