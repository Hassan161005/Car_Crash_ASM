;Project final, Memeber: Hassan Akhtar (24L-0722), Muhammad Ahmad Irfan (24L-0972)

[org 0x0100]
jmp start
old_kb_isr  dd 0
old_timer_isr   dd 0
buffer1: times 80 dw 0
currLane: dw 1 ; initially 1(middle lane)
msg_gameover  db "GAME OVER!", 0
msg_score     db "FINAL SCORE: ", 0
UpdateFlag: dw 0
TickCount: db 0
PauseBuffer: times 2000 dw 0
score: dw 0;
isPaused: dw 0
collDetected: dw 0; collision
Exited: dw 0; pressed y
pauseMsg: db 'Are you sure you want to exit the game?(Y) to exit', 0
resumeMsg: db 'Press ESC to Resume', 0
GameNameMsg: db ' *** Neela Daala *** ', 0
rollNumMsg1: db ' 24L-0722 BCS-3H ', 0
rollNumMsg2: db ' 24L-0972 BCS-3H ', 0
nameMsg1: db ' Hassan Akhtar ', 0
nameMsg2 : db ' Ahmad Irfan ', 0
semesterMsg: db ' Semester: Fall 2025 ', 0
gameRuleMsg: db ' Avoid Neela Daala And Collect the Bonus! ' , 0
gameStartMsg: db ' PRESS ANY KEY TO START ! ', 0
colmsg: db ' OOPS! You Hit The Car :( ' ,0
rand_seed       dw 0A55Ah           ; Do not change
last_random     dw 0

rand_0_2_strict:
        call rand_16bit
        mov dx, 0
        mov bx, 3
        div bx                      ; DX = 0,1,2
        mov ax, dx
        ret

rand_16bit:
        push bx 
		push cx 
		push dx 
		push si 
		push di 
		push ds
        mov ax, 0040h
        mov ds, ax
        mov bx, [ds:006Ch]
        mov dx, [ds:006Eh]
        mov ax, 0040h
        mov ds, ax
        mov si, 001Ah
        mov di, 001Ch
        mov al, [ds:si]
        xor bl, al
        mov al, [ds:di]
        xor bh, al
        mov al, 0x00
        out 70h, al
        in  al, 71h
        xor bl, al
        mov al, 0x02
        out 70h, al
        in  al, 71h
        xor bh, al
        mov ax, 0B800h
        mov ds, ax
        mov al, [ds:0]
        xor bl, al
        mov cx, 0
.chaos_loop:
        inc cx
        in al, 60h
        xor bl, al
        loop .chaos_loop
        mov ax, [cs:rand_seed]
        mov dx, 0xE66D
        mul dx
        add ax, 0xB
        mov [cs:rand_seed], ax
        ror ax, 3
        xor ax, bx
        xor ax, dx
        mov [cs:last_random], ax
        pop ds 
		pop di 
		pop si 
		pop dx 
		pop cx 
		pop bx
        ret

delay:
    mov cx, 0FFFFh   ; adjust this value for longer/shorter delay
d1: 
    loop d1
    ret


clrscr:
push es
push di
push ax
push cx
mov ax, 0xb800
mov es, ax
mov di, 0
mov cx, 2000
mov ax, 0x0720
cld	
rep stosw
pop cx
pop ax
pop di
pop es
ret

;COl Funct
printCOl:
push bp
mov bp, sp
sub sp,2
mov word[bp-2], 0 ; lastRow 
push ax
push di

push bx
push dx
mov ax, 0xb800
mov es, ax
mov ax, word[bp+10]
mov word[bp-2], ax


L1:
mov bx,80
mov ax, word[bp+8]
mul bx
add ax, [bp+6]
shl ax,1
mov di , ax
mov bx, [bp+4]
mov [es:di], bx
add word[bp+8],1
mov bx, word[bp+8]
cmp word[bp-2], bx
jne L1
pop dx
pop bx
pop di
pop ax
mov sp,bp
pop bp
ret 8

printTrafPole:
push bp
mov bp,sp
push ax
push es
push di
mov ax,0xB800
mov es, ax
mov di,3870
mov ax,0x2fba
mov [es:di],ax
sub di,160
mov [es:di],ax
sub di,160
mov [es:di],ax
sub di,160
mov [es:di],ax
mov ax, 0x8afe
sub di,160
mov [es:di],ax
mov ax, 0x0efe
sub di,160
mov [es:di],ax
mov ax, 0x04fe
sub di,160
mov [es:di],ax
mov di,3968
mov ax,0x2fba
mov [es:di],ax
sub di,160
mov [es:di],ax
sub di,160
mov [es:di],ax
sub di,160
mov [es:di],ax
mov ax, 0x8afe
sub di,160
mov [es:di],ax
mov ax, 0x0efe
sub di,160
mov [es:di],ax
mov ax, 0x04fe
sub di,160
mov [es:di],ax
pop di
pop es
pop ax
pop bp
ret

PrintTree:
	push bp
	mov bp,sp
    push ax
    push cx
    push di
    push es

    mov ax, 0xB800
    mov es, ax
    mov di, [bp+4]                     ; BX mein offset daal ke call karo
	mov ax,0x2020
    mov [es:di],ax
	add di, 158
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,154
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,2
	mov [es:di],ax
	add di,156
	mov ax, 0x6620
	mov [es:di],ax

    pop es
    pop di
    pop cx
    pop ax
	pop bp
    ret 2
;Landscape Funct
printLaneMark:
push bp
mov bp,sp
sub sp,2
mov word[bp-2],0
push ax

push di
push es
push cx
mov ax, 0xb800
mov es,ax
mov word[bp-2],5

mov di,64
plm1:
mov ax,0x7fdb
mov cx,3
plm1a: mov [es:di],ax
add di,160
loop plm1a
mov ax,0x77db
mov cx,2
plm1b: mov [es:di],ax
add di,160
loop plm1b
sub word[bp-2],1
cmp word[bp-2],0
jne plm1
mov di,94
mov word[bp-2],5
plm2:
mov ax,0x0fdb
mov cx,3
plm2a: mov [es:di],ax
add di,160
loop plm2a
mov ax,0x77db
mov cx,2
plm2b: mov [es:di],ax
add di,160
loop plm2b
sub word[bp-2],1
cmp word[bp-2],0
jne plm2
pop cx
pop es
pop di

pop ax
mov sp,bp
pop bp
ret
printLS:
push bp
mov bp, sp
sub sp,2
mov word[bp-2],0  ;stores colNum (0-16) and (63-79)
push ax
push di
push cx
push dx
mov ax, 0xb800
mov es, ax 
mov di,0
mov cx, 17
mov dx, 0x2adb
printLeft:
push 25
push 0
push word[bp-2]
push dx
call printCOl
add word[bp-2],1
sub cx,1
cmp cx, 0
jne printLeft
mov cx, 17
mov word[bp-2],63
printRight:
push 25
push 0
push word[bp-2]
push dx
call printCOl
add word[bp-2],1
sub cx,1
cmp cx, 0
jne printRight
call printTrafPole
push 170
call PrintTree
push 182
call PrintTree
push 1136
call PrintTree

push 2410
call PrintTree
push 2422
call PrintTree
push 296
call PrintTree
push 308
call PrintTree
push 1262
call PrintTree

push 2536
call PrintTree
push 2548
call PrintTree
call PrintTree
pop dx
pop cx
pop di
pop ax
mov sp,bp
pop bp
ret
;Used in function print raod
printFootpath:
push bp
mov bp,sp
sub sp,2
mov word[bp-2],0 ;current row
push ax
push di
push cx
push dx
push bx
mov ax, 0xb800
mov es, ax
mov cx, 24
mov di,0

L2: mov ax, word[bp-2]
	mov bx,80
	mul bx
	add ax, word[bp+8]
	shl ax,1
	mov di,ax
	mov bx, word[bp+6]
	mov [es:di], bx
	add word[bp-2],1
	sub cx,1
	cmp cx,0
	jz exit
	mov ax, word[bp-2]
	mov bx,80
	mul bx
	add ax, word[bp+8]
	shl ax,1
	mov di,ax
	mov bx, word[bp+4]
	mov [es:di], bx
	add word[bp-2],1
	sub cx,1
	cmp cx,0
	jne L2
	exit:
	mov ax,0xb800
	mov es, ax
	mov word[es:3874],0xef02
	mov word[es:3964],0xef02
	pop bx
	pop dx
	pop cx
	pop di
	pop ax
	mov sp, bp
	pop bp
	ret 6



PrintRoad:
push bp
mov bp, sp
sub sp, 2
mov word[bp-2], 0x7020
sub sp,2
mov word[bp-4], 0x0edb
sub sp,2
mov word[bp-6],0x00db
push ax
push di
push bx 
push dx
push cx
mov ax, 0xbc00
mov es, ax
mov di, 0
mov dx, 18
;RoadColor
roadColor:
push 25
push 0
push dx
push word[bp-2]
call printCOl
add dx,1
cmp dx, 62
jne roadColor
;FootPath
FootPath:
push 17
push word[bp-4]
push word[bp-6]
call printFootpath
push 62
push word[bp-4]
push word[bp-6]
call printFootpath
;Lane
call printLaneMark
pop cx
pop dx
pop bx
pop di
pop ax
mov sp, bp
pop bp
ret
printCollide:
push bp
mov bp,sp
sub sp,2
mov word[bp-2],0x96db ;car body color
push ax
push di
push dx
push bx
push cx
mov ax, 0xb800
mov es, ax
mov ax,word[bp+4]
cmp ax, 0
je pcl1
cmp ax,1
je pcl2
cmp ax,2
je pcl3
jmp pclExit
pcl1:
mov cx,8
mov bx, 21
L5a:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L5a
jmp pclExit

pcl2:
;main blue body

mov cx,8
mov bx, 36
L5b:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L5b
jmp pclExit
pcl3:
;main blue body

mov cx,8
mov bx, 51
L5c:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L5c
pclExit:
pop cx
pop bx
pop dx
pop di
pop ax
mov sp,bp
pop bp
ret 2
;Printing Car
PrintCar:
push bp
mov bp,sp
sub sp,2
mov word[bp-2],0x00db ;black tires
sub sp,2
mov word[bp-4],0x6020 ;car body color
sub sp,2
mov word[bp-6], 0x0720
push ax
push di
push dx
push bx
push cx
mov ax, 0xb800
mov es, ax
mov di, 0
mov ax,word[bp+4]
cmp ax, 0
je pc1
cmp ax,1
je pc2
cmp ax,2
je pc3
jmp pcExit
pc1:
;main blue body

mov cx,8
mov bx, 21
L3a:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L3a
;Tires
Tires1:
mov di,3240
mov bx, [bp-2]
mov [es:di], bx
mov di, 3720
mov [es:di], bx
mov di,3258
mov [es:di], bx
mov di, 3738
mov [es:di], bx
;Mirrors
mirror1:
mov di,3244
mov bx, 0x60df
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,3564
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 3082
mov bx, 0xefdf
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 3722
mov bx, 0x64fe
mov [es:di], bx
add di,14
mov [es:di], bx
jmp pcExit

pc2:
;main blue body

mov cx,8
mov bx, 36
L3b:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L3b
;Tires
Tires2:
mov di,3270
mov bx, [bp-2]
mov [es:di], bx
mov di, 3750
mov [es:di], bx
mov di,3288
mov [es:di], bx
mov di, 3768
mov [es:di], bx
;Mirrors
mirror2:
mov di,3274
mov bx, 0x60df
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,3594
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 3112
mov bx, 0xefdf
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 3752
mov bx, 0x64fe
mov [es:di], bx
add di,14
mov [es:di], bx
jmp pcExit

pc3:
;main blue body

mov cx,8
mov bx, 51
L3c:
push 24 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz L3c


;Tires
Tires3:
mov di,3300
mov bx, [bp-2]
mov [es:di], bx
mov di, 3780
mov [es:di], bx
mov di,3318
mov [es:di], bx
mov di, 3798
mov [es:di], bx
;Mirrors
mirror3:
mov di,3304
mov bx, 0x60df
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,3624
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 3142
mov bx, 0xefdf
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 3782
mov bx, 0x64fe
mov [es:di], bx
add di,14
mov [es:di], bx
pcExit:
pop cx
pop bx
pop dx
pop di
pop ax
mov sp,bp
pop bp
ret 2


;remove car for Rotation
removeCar:
push bp
mov bp, sp
sub sp,2
mov word [bp-2], 0x7020
push ax 
push bx
push cx
mov cx,10
mov ax, [bp+4] ; basically global variable current lane
cmp ax, 0
je lane1
cmp ax, 1
je lane2
cmp ax,2
je lane3
lane1: mov bx,20
rc1:
push 25 ; end row 25th (which is basically 24)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jz rcExit
jmp rc1
lane2: mov bx,35
rc2:
push 25 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jz rcExit
jmp rc2
lane3: mov bx,50
rc3:
push 25 ; end row 24th (which is basically 23)
push 19 ; start row
push bx ; column num
push word[bp-2] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jz rcExit
jmp rc3
rcExit:
pop cx
pop bx
pop ax
mov sp,bp
pop bp
ret 2
;Printing Live SCORE
PrintLiveScrore:
push bp
mov bp,sp
push ax
push di
push es
mov ax ,0xB800
mov es, ax
mov ax, [currLane]
cmp ax,0
je pls1
cmp ax, 1
je pls2
cmp ax,2
je pls3
jmp plsExit
pls1:
        mov ax, [score]                 ; ← Tumhara score
       mov di,3884
		jmp PS
pls2:
        mov ax, [score]                 ; ← Tumhara score
       mov di,3914
		jmp PS
pls3:
        mov ax, [score]                 ; ← Tumhara score
       mov di,3944
		
PS:
        mov bx, 10
        mov cx, 5
     
ext:
        xor dx, dx
        div bx
        push dx                         ; Digit save
        loop ext
        mov cx, 5
      
printscr:
        pop dx
		mov dh,  0x70         ;black Color on road
        add dl, '0'                     
        mov [es:di], dx                 ;
        add di, 2
        loop printscr  
plsExit:
pop es
pop di
pop ax
pop bp
ret 

;Rotation
MoveScreen:
    push ds
    push es
	push ax 
	push cx
	cld
    mov ax, 0xB800
    mov ds, ax           
    mov si, 3840        
    mov ax, cs
    mov es, ax           
    mov di, buffer1
    mov cx, 80           
    cld
    rep movsw
	
   mov ax, 0xB800
    mov ds, ax
    mov es, ax
    std                 
    mov si, 3998 - 80*2  
    mov di, 3998        
    mov cx, 24*80        
    rep movsw
    cld     

 mov ax, 0xB800
    mov es, ax
    mov di, 0
    mov ax, cs
    mov ds, ax
    mov si, buffer1
    mov cx, 80
	cld
	rep movsw
	pop cx
	pop ax	
   pop es
    pop ds
    ret
		
PrintIncomingCars:
push bp
mov bp,sp
sub sp,2
mov word[bp-2],0x00db ;black tires
sub sp,2
mov word[bp-4],0x1020 ;car body color
sub sp,2
mov word[bp-6], 0x0420 ; mirror balck color
push ax
push di
push dx
push bx
push cx
mov ax, 0xb800
mov es, ax
call rand_0_2_strict
cmp al, 0
je pic1
cmp al,1
je pic2
cmp al,2
je pic3
pic1:
;Blue body
mov cx,8
mov bx, 21
l4a:
push 5 ; end row 5th (which is basically 4)
push 0 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz l4a
;Tires
Tires4:
mov di,200
mov bx, [bp-2]
mov [es:di], bx
mov di, 680
mov [es:di], bx
mov di,218
mov [es:di], bx
mov di, 698
mov [es:di], bx
;Mirrors
mirror4:
mov di,524
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,204
mov bx, 0x10cd
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 682
mov bx, 0x9fdc
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 42
mov bx, 0x14f8
mov [es:di], bx
add di,14
mov [es:di], bx
jmp picExit
pic2:
mov cx,8
mov bx, 36
l4b:
push 5 ; end row 5th (which is basically 4)
push 0 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz l4b
;Tires
Tires5:
mov di,230
mov bx, [bp-2]
mov [es:di], bx
mov di, 710
mov [es:di], bx
mov di,248
mov [es:di], bx
mov di, 728
mov [es:di], bx
;Mirrors
mirror5:
mov di,554
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,234
mov bx, 0x10cd
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 712
mov bx, 0x9fdc
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 72
mov bx, 0x14f8
mov [es:di], bx
add di,14
mov [es:di], bx
jmp picExit
pic3:
mov cx,8
mov bx, 51
l4c:
push 5 ; end row 5th (which is basically 4)
push 0 ; start row
push bx ; column num
push word[bp-4] ; char and attribute to print
call printCOl
add bx,1
sub cx,1
jnz l4c
;Tires
Tires6:
mov di,260
mov bx, [bp-2]
mov [es:di], bx
mov di, 740
mov [es:di], bx
mov di,278
mov [es:di], bx
mov di, 758
mov [es:di], bx
;Mirrors
mirror6:
mov di,584
mov bx, [bp-6]
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
mov di,264
mov bx, 0x10cd
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
add di,2
mov [es:di], bx
;lights
mov di, 742
mov bx, 0x9fdc
mov [es:di], bx
add di,14
mov [es:di], bx
mov di, 102
mov bx, 0x14f8
mov [es:di], bx
add di,14
mov [es:di], bx
picExit:
pop cx
pop bx
pop dx
pop di
pop ax
mov sp,bp
pop bp
ret 

;bonus objects
printBonus:
push bp
mov bp ,sp
push ax
push bx
push es
push di
mov ax, 0xb800
mov es ,ax
call rand_0_2_strict
cmp al,0
je pb1
cmp al,1
je pb2
cmp al,2
je pb3
pb1:
mov di,48
mov ah,0x6e
mov al,0x24
mov [es:di],ax
add di,2
mov [es:di],ax
jmp pbExit
pb2:
mov di, 78
mov ah,0x6e
mov al,0x24
mov [es:di],ax
add di,2
mov [es:di],ax
jmp pbExit
pb3:
mov di, 108
mov ah,0x6e
mov al,0x24
mov [es:di],ax
add di,2
mov [es:di],ax
pbExit:
pop di
pop es
pop bx
pop ax
pop bp

ret 

;Remove incoming car and bonus passing through
RemoveIncomingObjects:
push bp
mov bp,sp
push ax
push bx
push cx
push es
push di
push ds
push si
mov ax, 0xb800
mov ds , ax
mov es,ax
mov cx, 10

ric1:
mov di, 3880
mov ax,0x7020
rep stosw
mov cx,10
ric2:
mov di,3910
mov ax,0x7020
rep stosw
mov cx,10
ric3:
mov di,3940
mov ax,0x7020
rep stosw

pop si
pop ds
pop di
pop es
pop cx
pop bx
pop ax
pop bp
ret

;check collisions
CheckCollision:
push bp
mov bp,sp
push ax
push es
push di
mov ax, 0xb800
mov es,ax
mov ax, [currLane]
cmp ax, 0
je cfc1
cmp ax, 1
je cfc2
cmp ax,2
je cfc3
jmp cfcExit
cfc1:
mov di, 3090
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di, 3250
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di, 3410
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di, 3570
mov ax, [es:di]
cmp ax, 0x1020
je colFound

jmp cfcExit
cfc2:
mov di,3120
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di,3280
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di,3440
mov ax, [es:di]
cmp ax, 0x1020

je colFound
jmp cfcExit
cfc3:
mov di, 3150
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di, 3310
mov ax, [es:di]
cmp ax, 0x1020
je colFound
mov di, 3470
mov ax, [es:di]
cmp ax, 0x1020

jne cfcExit
colFound:
mov word [collDetected],1

cfcExit:
pop di
pop es
pop ax
pop bp
ret

checkBonusCollision:
push bp
mov bp,sp
push ax 
push es
push di
mov ax, 0xb800
mov es,ax
mov ax, [currLane]
cmp ax, 0
je fbc1
cmp ax, 1
je fbc2
cmp ax,2
je fbc3
jmp fbcExit
fbc1:
mov di, 3090
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3250
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3410
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3570
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3730
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound

jmp fbcExit
fbc2:
mov di,3120
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di,3280
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di,3440
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di,3600
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di,3760
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound

jmp fbcExit
fbc3:
mov di, 3150
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3310
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3470
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3630
mov ax, [es:di]
cmp ax, 0x6e24
je bonusFound
mov di, 3790
mov ax, [es:di]
cmp ax, 0x6e24

jne fbcExit
bonusFound:
je bonusInc
jmp fbcExit
bonusInc:
add word [score],100

fbcExit:
pop di
pop es
pop ax
pop bp
ret

pause:;pauses the game by using the interrupt mask port and disabling timer and returning to old kbisr
push ax
push si
push di
push cx
push es
push ds
in al, 0x21
or al, 1
out 0x21, al
mov cx, 2000
mov di, PauseBuffer
mov si, 0
push cs
pop es
mov ax, 0xB800
mov ds,ax
rep movsw
call clrscr
mov ax, 0xB800
mov es, ax
mov si, pauseMsg
push cs
pop ds
mov di, 2120
mov ah, 0x07
printingPauseText:
lodsb
cmp al, 0
je textDone
stosw
jmp printingPauseText
 
   
textDone:

mov si, resumeMsg
push cs
pop ds
mov di, 1662
mov ah, 0x07
printingResumeText:
lodsb
cmp al, 0
je textDone2
stosw
jmp printingResumeText
textDone2:
pop ds
pop es
pop cx
pop di
pop si
pop ax
ret
copyFrontPauseBuffer:
push ax
push si
push di
push cx
push es
push ds

push cs
pop ds
mov ax, 0xB800
mov es, ax
mov si, PauseBuffer
mov di, 0
mov cx, 2000
rep movsw


pop ds
pop es
pop cx
pop di
pop si
pop ax
ret

kbisr:
    push ax
    push bx
    push es
    push ds              ; Save DS
   
    push cs             ; Set DS = CS so we can access our data
    pop ds

    in al, 0x60

cmp word [isPaused],1
je skipLaneMoves

    test al, 0x80;   checks if bit 7 is one or not if if one it means not pressed else otherwise
    jnz noPress

    cmp al, 0x4B
    je moveLeft

    cmp al, 0x4D
    je moveRight

cmp al, 0x01
jne noPress
mov word [isPaused], 1
call pause
jmp noPress


    jmp noPress

moveLeft:
mov word [isPaused], 0
    cmp word [currLane], 0
    je noPress

	push word[currLane]
	call removeCar
    sub word [currLane], 1
	call CheckCollision
	call checkBonusCollision
    jmp noPress

moveRight:
    cmp word [currLane],2 
    je noPress

push word[currLane]
	call removeCar
    add word [currLane], 1
	call CheckCollision
	call checkBonusCollision
    jmp noPress
skipLaneMoves:
cmp al, 15h          ; Y key pressed?
je  yPressed
jmp below
yPressed:
mov word[Exited],1
jmp noPress
below:
cmp al, 0x01
jne noPress
in al, 0x21
and al, 0xFC;enables irq 0 and irq1 aka timer and keyboard irq
out 0x21, al
call copyFrontPauseBuffer
mov word [isPaused], 0
noPress:
    
    mov al, 0x20
    out 0x20, al

    pop ds              ; Restore DS
    pop es
    pop bx
    pop ax
    iret


Timer:;timer interrupt
cmp word[collDetected],1
je exitTimer
cmp word[Exited],1
je exitTimer
push word[currLane]
call removeCar
call RemoveIncomingObjects


call MoveScreen
call CheckCollision

call checkBonusCollision
push word[currLane]
call PrintCar
call PrintLiveScrore


mov word [UpdateFlag], 1
exitTimer:
call delay

mov al, 0x20
out 0x20, al
iret

getLength:;stores the length of 0 terminated message in cx             
    push ax
    push si
    xor cx, cx

nextCharLenCheck:
    lodsb
    test al, al
    jz doneGetLength
    inc cx
    jmp nextCharLenCheck

doneGetLength:
    pop si
    pop ax
    ret
	printUsingSoftwareInt:
  ; DH=row, DL=col, BL=color, CX=len, SI=string // Taken from book

    push ax
    push bx
    push cx
    push dx
    push si
    push es

    push cs
    pop es
    mov bp, si   ; BP = string offset

    mov ah, 13h  ; Write String
    mov al, 00h  ; donot Update cursor after writing
    mov bh, 0    ; Page 0 always
    int 10h

    pop es
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
	

printIntroScreen:
mov cx, 2000
mov ax, 0xB800
mov es, ax
mov ax, 0x3F20
mov di, 0
rep stosw

mov bl, 0x70
mov si, GameNameMsg
call getLength
mov dh, 3
mov dl, 30
call printUsingSoftwareInt

mov si, nameMsg1
call getLength
MOV dh, 6
mov dl, 33
call printUsingSoftwareInt
mov si, rollNumMsg1
call getLength
MOV dh, 7
mov dl, 32
call printUsingSoftwareInt

mov si, nameMsg2;
call getLength
MOV dh, 11
mov dl, 34
call printUsingSoftwareInt
mov si, rollNumMsg2;
call getLength
MOV dh, 12
mov dl, 32
call printUsingSoftwareInt

mov si, semesterMsg
call getLength
mov dh, 16
mov dl, 30
call printUsingSoftwareInt

MOV si, gameRuleMsg
call getLength
mov dh, 19
mov dl, 20
call printUsingSoftwareInt
mov si, gameStartMsg
call getLength
mov bl, 0x87
mov dh, 22
mov dl, 28
call printUsingSoftwareInt
IntroInputWait:
mov ah, 0x01
int 0x16
jz IntroInputWait  

ret
PrintcolMsg:
    push ax 
	push bx 
	push cx 
	push dx 
	push si 
	push es

    mov ax, 0xB800
    mov es, ax

    ; Position: Row 10, Col 23
    mov di, 12*160 + 26*2

    mov si, colmsg
    mov ah, 0x74                 ; White on red

.print_loop:
    lodsb                        ; AL = next char
    test al, al
    jz .done                     ; NULL terminator pe ruk jao
    cmp al, '$'                  ; Ya $ pe ruk jao (old style)
    je .done

    mov [es:di], ax              ; Direct video memory write (fast & safe!)
    add di, 2
    jmp .print_loop

.done:
    pop es 
	pop si 
	pop dx 
	pop cx 
	pop bx 
	pop ax
    ret

start:
call printIntroScreen
xor ax, ax
mov es, ax
cli
mov ax, [es:8*4]
    mov word [old_timer_isr], ax
    mov ax, [es:8*4+2]
    mov word [old_timer_isr+2], ax
mov word [es:8*4], Timer;hooked timer which increments tickcount every tick
mov [es:8*4+2], cs
xor ax, ax
mov es, ax
mov ax, [es:9*4]
    mov word [old_kb_isr], ax
    mov ax, [es:9*4+2]
    mov word [old_kb_isr+2], ax
mov word [es:9*4], kbisr
mov [es:9*4 + 2], cs

sti
call clrscr
call printLS
call PrintRoad
Animation:
cmp word[collDetected],1
je terminate
cmp word[Exited],1
je terminate
cmp word [UpdateFlag], 1
jne Animation
mov word [UpdateFlag], 0
inc byte [cs:TickCount]
cmp byte [TickCount], 5
je SpawnBonus
cmp byte [TickCount], 0
jne NoBonus
SpawnBonus:
call printBonus
NoBonus:
cmp byte [TickCount], 18 ;every 3 seconds as tick increases approx 18 every second
jb noSpawn
call PrintIncomingCars
call PrintIncomingCars
mov byte [TickCount], 0
noSpawn:

jmp Animation
terminate:

push word[currLane]
call printCollide
call PrintcolMsg
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
call delay
cli
   mov ax,0
   mov es,ax
    mov ax, word [old_kb_isr]       ; offset
    mov dx, word [old_kb_isr+2]     ; segment
    mov [es:9*4], ax
    mov [es:9*4+2], dx
    in  al, 0x21
    and al, 0xFD                    ; Bit 1 = 0 tha IRQ1 unmasked
    out 0x21, al
    mov ax, word [old_timer_isr]
    mov dx, word [old_timer_isr+2]
    mov [es:8*4], ax
    mov [es:8*4+2], dx
    ; IRQ0 (Timer) ko unmask karo (just in case)
    in  al, 0x21
    and al, 0xFE                  
    out 0x21, al
    sti

        call clrscr
 mov ax, 0xB800
        mov es, ax
        mov di, 10*160 + 35*2           ; Center
        mov si, msg_gameover
        mov ah, 0xcF                    ; Red blinking
go_loop:
        lodsb
        test al, al
        jz score_line
        stosw
      
        jmp go_loop

score_line:
        mov di, 13*160 + 30*2           
        mov si, msg_score
        mov ah, 0x0F                    ; White
score_text_loop:
        lodsb
        test al, al
        jz print_digits_start
       stosw
        jmp score_text_loop

print_digits_start: 
        mov ax, [score]                 ; ← Tumhara score
        mov si, di                      
        add si, 4                      

        mov bx, 10
        mov cx, 5
        xor dx, dx       
extract:
        xor dx, dx
        div bx
        push dx                         ; Digit save
        loop extract
        mov cx, 5
        mov ah, 0x0E                    ; Yellow color
print_digit:
        pop dx
		mov dh,  0x0F         
        add dl, '0'                     
        mov [es:si], dx                 ;
        add si, 2
        loop print_digit      
hold:
        in al, 60h
        cmp al, 1                       ; ESC pressed?
        jne hold

call clrscr
        mov ax, 0x4C00
        int 0x21