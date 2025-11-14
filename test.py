import unittest
from subprocess import CalledProcessError, Popen, PIPE

PROG_FILE_NAME = 'programm'

class DictTest(unittest.TestCase):

    def handle(self, input, expectedOutput, expectedError=''):
        p = Popen([f'./{PROG_FILE_NAME}'], shell=None, stdin=PIPE, stdout=PIPE, stderr=PIPE)
        (output, error) = p.communicate(input.encode())

        self.assertEqual(0, p.returncode, 'not zero exit code')

        realOutput = output.decode()
        realError = error.decode()

        self.assertEqual(expectedOutput, realOutput, 'wrong answer')
        self.assertEqual(expectedError, realError, 'unexpected error')


    def test_not_existing_word(self):
        self.handle("abobs", "", "Key not found!")

    def test_empty_word(self):
        self.handle("", "empty_word explanation")

    def test_correct_word(self):
        self.handle("correct_word", "correct_word explanation")

    def test_empty_value_word(self):
        self.handle("empty_value_word", "")

    def test_word_with_spaces(self):
        self.handle("word with spaces", "word_with_spaces explanation")

    def test_many_spaces_word(self):
        self.handle("  many   spaces  word    ", "many_spaces_word explanation")

    def test_word_with_endlines(self):
        self.handle("word\nwith\n\nendlines", "word_with_endlines explanation")

    def test_word_with_tabs(self):
        self.handle("word\t\twith\ttabs", "word_with_tabs explanation")

    def test_random_characters_word(self):
        self.handle(" ajslkdfl ' 89 12 8 9#&*!!20 -08230-", "random_characters_word explanation")

    def test_max_length_word(self):
        self.handle("t"*255, "max_length_word explanation")

    def test_too_long_word(self):
        self.handle("t"*256, "", "String is too long!")


if __name__ == "__main__":
       unittest.main()
