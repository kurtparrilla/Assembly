mov ax, 0B800H
mov es, ax

mov byte[es:0], 'A'
mov byte[es:2], 'B'
mov byte[es:4], 'C'
mov byte[es:6], 'D'
mov byte[es:8], 'E'
mov byte[es:10], 'F'
mov byte[es:12], 'G'
mov byte[es:14], 'H'
mov byte[es:16], 'I'
mov byte[es:18], 'J'

mov bl, byte[es:18]

mov ah, 0
int 16h

mov si, 16
mov di, 18

loopHere:
  mov al, byte[es:si]
  mov byte[es:di], al 
  
  sub si, 2
  sub di, 2

  cmp di, 0 
  jne loopHere

mov byte[es:0], bl

int 20h
