; =============================================================================
; Project       : bloopLoader
; Module name   : -
; File name     : hello.asm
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
[org 0x7c00]            ; BIOS loads boot sector at 0x7C00

mov si, message         ; point to string
call printString

hlt                     ; halt the CPU



; -----------------------------------------------------------------------------
; ROUTINE: printString
; -----------------------------------------------------------------------------
printString:
  mov ah, 0x0E       ; BIOS teletype output
.next_char:
  lodsb              ; load byte from [SI] into AL
  cmp al, 0
  je .done
  int 0x10           ; BIOS interrupt to print AL
  jmp .next_char
.done:
  ret




message db "hello!", 0

times 510 - ($-$$) db 0  ; pad boot sector to 510 bytes
dw 0xAA55                ; boot signature

