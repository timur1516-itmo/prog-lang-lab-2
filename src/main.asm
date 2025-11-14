; main
%include "words.inc"
%include "dict.inc"
%include "lib.inc"
%define MAX_KEY_SIZE 256
%define DICT_FIRST_EL first_word
section .rodata
buffer_overflow_message: db "String is too long!", 0
key_not_found_message: db "Key not found!", 0
section .text
global _start
_start:
	sub rsp, MAX_KEY_SIZE		; Выделили место для считываемого ключа
	mov rdi, rsp				; задали его адрес
	mov rsi, MAX_KEY_SIZE		; размер
	call read_string			; и прочитали слово

	test rax, rax				; Если код воврата 0 => чтение не успешно, поэтому
	jz .buffer_overflow			; говорим о переполнении буфера и выходим

	mov rdi, rax				; Извлекли адрес начала слова из возврата
	mov rsi, DICT_FIRST_EL		; задали первый элемент словаря
	call find_word				; и вызвали функцию поиска

	test rax, rax				; Если ключ не найден
	jz .key_not_found			; то выводим соответвующее сообщение и выходим

	mov rdi, rax				; Записали адрес начала ключа
	call get_value				; и вызвали метод для получения адреса начала значения

	mov rdi, rax				; Записали адрес начала значения
	call print_string			; Печатаем значение по ключу
	jmp .exit				; Выходим

 .buffer_overflow:
	mov rdi, buffer_overflow_message
	jmp .print_error

 .key_not_found:
	mov rdi, key_not_found_message

 .print_error:
	call print_error
	jmp .exit

 .exit:
	add rsp, MAX_KEY_SIZE			; Освобождаем выделенную память
	xor rdi, rdi				; Код возврата 0
	call exit
