mov ax, 0B800h
mov es, ax 

mov si, 0 
mov di, 10

mov byte[es:si], 'C'
mov al, byte[es:si]

mov byte[es:di], al
add di, 10 
mov byte[es:di], al
add di, 10
mov byte[es:di], al

int 20h
