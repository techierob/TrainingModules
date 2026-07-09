#!/bin/bash
source _conf/training_modules.functions
currentModule=1

output=$(cat <<EOF
MODULE 01: Globs
^^^^^^ ^^^ ^^^^^

In this module you will:
 - Use globs to match a group of files or directories in a directory
 - Perform an action on a subset of files that match a glob

Globs are pattern-matching expressions that are expanded by the shell.
For example, the '*' symbol in the command:
  echo *
will be expanded by the shell and will match files and directories in
the current directory that match the pattern, eg:
  00.sh 01.sh _conf README.md

Globs in bash include wildcards (eg. "*" and "?") and ranges ("[0-9").

1.  List all .txt files in the directory with the following command:
  ls *.txt
¬
2.  List all files in the directory with the string "tmp" at the start of
of their name using the following command:
  ls tmp*
¬
3.  List all .txt files in the directory with the string "tmp" at the start
of their name using the following command:
  ls tmp*.txt
¬
4.  List all files that have an integer in the range 0-9 in their name
using the following command:
  ls *[0-9]*
¬
5.  List all .txa and txb files in the directrory using the command:
  ls *.tx[ab]
¬
6.  List all files ending in .tx followed by one more character in the
directory using the command:
  ls *.tx?
¬
EOF
)

runModule "$output" "$currentModule"
