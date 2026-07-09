#!/bin/bash
source _conf/training_modules.functions
currentModule=0

output=$(cat <<EOF
MODULE 00: Basics
^^^^^^ ^^^ ^^^^^^

In this module you will:
 - Change the working directory
 - Show the working directory
 - Create a file
 - List the contents of a directory
 - Delete a file
 - Concatenate standard output (stdout) to a file
 - Copy a file
 - Append stdout to a file

1.  Change the working directory to "00" with the following command:
  cd 00
¬
2.  Confirm the working directory with the following command:
  pwd
¬
3.  Create the file "testfile1.txt" using the following command:
  touch testfile1.txt
¬
4.  List the contents of the directory:
  ls
¬
5.  Delete the file "testfile1.txt" with the following command:
  rm testfile1.txt
¬
6.  Concatenate stdout from the "ls" command to the file "testfile1.txt"
  ls > testfile1.txt
¬
7.  Write the string "Hello, world" to a file:
  echo "Hello, world" > testfile2.txt
¬
8.  Copy the file "testfile2.txt" to "testfile3.txt":
  cp testfile2.txt testfile3.txt
¬
9.  Append the string "Goodbye, world" to testfile3.txt:
  echo "Goodbye, world" >> testfile3.txt
¬
10. Navigate to the parent directory:
  cd ..
¬
EOF
)

runModule "$output" "$currentModule"
