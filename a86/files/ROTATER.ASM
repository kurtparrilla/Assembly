mov ax, 0B800H
mov es, ax 
mov si, 160

start:
  mov bp, 0 
  row:
    mov di, bp 
    add di, 158 

    mov bx, w[es:di]
    mov cx, 79

  rotate:
    mov ax, w[es:di-2]
    mov w[es:di], ax
    sub di, 2
    dec cx
    jnz rotate

    mov w[es:di], bx 
    add bp, 160 
    cmp bp, 4000
    jb row
    mov cx, 0FFFFh
  delay:
    dec cx
    jnz delay

  dec si 
  jnz start

int 20h
