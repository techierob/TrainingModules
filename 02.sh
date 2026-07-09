#!/bin/bash
source _conf/training_modules.functions
currentModule=2

output=$(cat <<EOF
MODULE 02: Regular Expressions
^^^^^^ ^^^ ^^^^^^^ ^^^^^^^^^^^

In this module you will:
 - Use the grep utility to match lines in a file

1.  The special characters "^" and "$" can be used in a regular expression
to denote the start or end of a line.
Find all lines in a file that begin with the characters "http" using
the command:
  grep "^http" testfile1.txt
¬
2.  The -c/--count flag for the grep command can be used to count the
number of lines that match a given pattern.
Count the number of empty lines in testfile1.txt using the command:
  grep -c "^$" testfile1.txt
¬
3.  Character classes are defined groups of characters or character ranges
that can be used to match specific characters.
Square brackets "[]" are used to define a character class and dashes "-"
can be used to define ranges within the character classes. For example:
  [abc]
would match a single instance of the character "a", "b" or "c", while:
  [0-9]
would match a single character in the range 0-9.
Find all lines matching the string "badger1", "badger2" or "badger3" using
character classes, eg:
  grep "badger[1-3]" testfile1.txt
¬
4.  Using the regex anchoring from question 1 and the character classes
from the previous question, match the strings "badger1", "badger2" and
"badger3" only when they appear at the end of a line in testfile1.txt
¬
5.  A wildcard "." can be used to match any single character. For
example: "d.g" could match the strings "dog", "dig", "dug" or any
other string where the letters "d" and "g" are separated by a single
character.
With this in mind, use the grep command to find all strings where the
characters "e" and "z" are separated by a single character in the file
testfile1.txt
¬
6.  Quantifiers are used to quantify how many instances of an expression
are to be matched. The "*" quantifer will match any number (0 or more)
of the preceeding expression. For example, "a*" would match any string
where 0 or more instances of the character "a" appear.
Other types of quantifier can be used with the extended (-E) or perl (-P)
parameters.
Using the examples from questions 5 and 6, find all strings in
testfile1.txt that start with the string "http" and end with the string
"badger".
¬
EOF
)

runModule "$output" "$currentModule"
