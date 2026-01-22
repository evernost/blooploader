; =============================================================================
; Project       : bloopLoader
; Module name   : -
; File name     : boot.asm
; File type     : x86 assembly
; Purpose       : tiny 'hello world'
; Author        : QuBi (nitrogenium@outlook.fr)
; Creation date : August 15th, 2025
; -----------------------------------------------------------------------------
; Best viewed with space indentation (2 spaces)
; =============================================================================

; -----------------------------------------------------------------------------
; ENTRY POINT
; -----------------------------------------------------------------------------
org 0x7C00              ; BIOS loads boot sector at 0x7C00
bits 16                 ; ?

start:
  mov si, message       ; Fetch the string

print:
    lodsb              ; AL = [SI], SI++
    cmp al, 0
    je hang
    mov ah, 0x0E       ; BIOS teletype output
    int 0x10
    jmp print

hang:
    cli
    hlt
    jmp hang

message db "BloopLoader says hello.", 0

times 510-($-$$) db 0   ; Pad boot sector to 510 bytes
dw 0xAA55               ; Insert the boot signature footer



