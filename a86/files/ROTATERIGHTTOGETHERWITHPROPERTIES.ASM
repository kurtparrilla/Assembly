mov ax, 0B800H
mov es, ax 

mov byte[es:0], 'A'
mov byte[es:1], 0Ch 
mov byte[es:2], 'B'
mov byte[es:3], 0Ah 
mov byte[es:4], 'C'
mov byte[es:5], 0Bh 
mov byte[es:6], 'D'
mov byte[es:7], 0Eh 
mov byte[es:8], 'E'
mov byte[es:9], 0Dh 

; Wait for key press
mov ah, 0 
int 16h 

mov bx, w[es:8]

mov si, 6 
mov di, 8 

loophere:
  mov ax, w[es:si]
  mov w[es:di], ax 

  sub si, 2 
  sub di, 2 

  cmp di, 0
  jne loophere

mov w[es:di], bx

int 20h
