mov ax, 0B800H
mov es, ax

mov byte[es:0], 'A'
mov byte[es:160], 'B'
mov byte[es:320], 'C'
mov byte[es:480], 'D'
mov byte[es:640], 'E'

mov ah, 0 
int 16h 

mov bl, byte[es:640]

mov si, 480
mov di, 640

loophere:
  mov al, byte[es:si]
  mov byte[es:di], al
  
  sub si, 160
  sub di, 160

  cmp di, 0 
  jne loophere

mov byte[es:di], bl 

int 20h 
