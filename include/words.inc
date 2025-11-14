%include "colon.inc"
%include "repeat_str.inc"
section .data

colon "", empty_word
db "empty_word explanation", 0 

colon "correct_word", correct_word
db "correct_word explanation", 0

colon "empty_value_word", empty_value_word
db 0

colon "word with spaces", word_with_spaces
db "word_with_spaces explanation", 0

colon "  many   spaces  word    ", many_spaces_word
db "many_spaces_word explanation", 0 

colon `word\nwith\n\nendlines`, word_with_endlines
db "word_with_endlines explanation", 0 

colon `word\t\twith\ttabs`, word_with_tabs
db "word_with_tabs explanation", 0

colon " ajslkdfl ' 89 12 8 9#&*!!20 -08230-", random_characters_word
db "random_characters_word explanation", 0 

repeat_str 255, "t"
colon j, max_length_word
db "max_length_word explanation", 0

colon "first_word", first_word
db "first_word explanation", 0
