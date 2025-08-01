[BITS 16]
[ORG 0x7C00] ; endreço da execução

start:
    ; Modo texto padrão
    mov ah, 0x00
    mov al, 0x03
    int 0x10

    ; Preenche a tela com azul escuro + texto amarelo
    mov ax, 0xB800 ; acessa a memória para desenhar na tela
    mov es, ax
    mov di, 0
    mov cx, 2000
    mov ah, 0x1E
    mov al, ' '
.fill:
    stosw
    loop .fill

    ; Mensagem épica da abertura do GT
    mov si, msg
    mov di, 960           ; Centraliza na tela (linha 12 aprox.)
.write:
    lodsb
    cmp al, 0
    je .sound
    mov ah, 0x1E          ; cor: amarelo brilhante
    stosw
     mov ah, 0x0E
        mov al, 'D'
        int 0x10 ;instruções da BIOS

    jmp .write


.sound:
    ; Efeitos sonoros simples com PC Speaker
    mov bx, 400
.soundloop:
    call beep
    add bx, 50
    cmp bx, 900
    jl .soundloop

.halt:
    jmp .halt

beep:
    mov al, 0xB6
    out 0x43, al
    mov ax, bx
    out 0x42, al
    mov al, ah
    out 0x42, al

    in al, 0x61
    or al, 3
    out 0x61, al

    mov cx, 5000
.delay:
    loop .delay

    in al, 0x61
    and al, 0xFC
    out 0x61, al
    ret



msg db "Seu sorriso e tao resplandecente que deixou meu coracao alegre!", 0

times 510 - ($ - $$) db 0
dw 0xAA55     ; Assinatura de boot