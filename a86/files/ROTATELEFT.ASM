mov ax, 0B800h
mov es, ax 

mov byte[es:0], 'A'
mov byte[es:2], 'B'
mov byte[es:4], 'C'
mov byte[es:6], 'D'
mov byte[es:8], 'E'

mov ah, 0 
int 16h 

mov bl, byte[es:0]

mov si, 2
mov di, 0 

loophere:
  mov al, byte[es:si]
  mov byte[es:di], al

  add si, 2
  add di, 2
  cmp di, 8
  jne loophere

mov byte[es:8], bl 

int 20h
