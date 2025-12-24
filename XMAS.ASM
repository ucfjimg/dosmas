	.model small
	.code

main:
	mov	ax, @data
	mov	ds, ax
	;
	; Merry Christmas
	;
	mov	ah, 9
	lea     dx, merry
	int	21h

	;
	; Star in white
	;
	lea	dx, white
	mov	ah, 9
	int	21h

	mov	ax, 1
	call    tree

	;
	; tree in green
	;
	lea	dx, green
	mov	ah, 9
	int	21h

	;
	; top
	;
	mov	cx, 7
	mov     ax, 3
main1:	call	tree
	add	ax, 2
	loop	main1

	;
	; trunk
	;
	mov	cx, 4
	mov	ax, 5
main2:	call	tree
	loop	main2

	;
	; Be nice and reset colors for DOS prompt
	;
	lea	dx, reset
	mov	ah, 9
	int	21h
	mov     ax, 4c00h
	int	21h

tree    proc    near
	push	cx
	push    ax		; count of *'s
	mov	bp, sp
	;
	; tab whole tree
	;
	mov	cx, 10		; indent
tree1:	mov	ah, 02h
	mov	dl, ' '
	int	21h
	loop	tree1
	;
	; tab to *'s
	;
	mov	ax, [bp]
	mov	cx, 20
	shr     ax, 1
	sub	cx, ax
tree2:	mov	ah, 02h
	mov	dl, ' '
	int	21h
	loop	tree2
	;
	; *'s
	;
	mov	cx, [bp]
tree3:	mov	ah, 02h
	mov	dl, '*'
	int	21h
	loop	tree3

	lea	dx, crlf
	mov	ah, 9
	int	21h
	pop     ax
	pop	cx
	ret

tree    endp

	.data
merry	db	1bh, '[31mMERRY CHRISTMAS FROM MSDOS 6.00 AND MASM 5.10!'
crlf	db	0dh, 0ah, '$'
green  	db	1bh, '[32m$'
white   db      1bh, '[37m$'
reset	db	1bh, '[0m$'
	.stack	256

	end	main
