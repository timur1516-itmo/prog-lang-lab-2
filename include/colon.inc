; macro
%define NEXT_ELEMENT 0          ; Обновляющийся указатель на следующий элемент
%macro colon 2
    %ifnstr %1
        %error "First argument in macro 'colon' must be string"
    %endif
    %ifid %2
        %2:                         ; Установили метку
        dq NEXT_ELEMENT             ; Установили ссылку на следующий элемент
        db %1, 0                    ; Установили ключ
        %define NEXT_ELEMENT %2     ; Обновили ссылку для следующего использования
    %else
        %error "Second argument in macro 'colon' must be id"
    %endif
%endmacro