#!/bin/bash

# === Find all .c files inside ./src ===
SRC_FILES=$(find ./src -name "*.c")
OUT_FILE="main.out"

echo "Compiling $SRC_FILES..."
clang -Wall -Wextra -O2 $SRC_FILES -o "$OUT_FILE"

if [ $? -eq 0 ]; then
    echo "Compilation successful. Running program:"
    echo "==========================="
    ./"$OUT_FILE"
    echo "==========================="
else
    echo "Compilation failed."
fi
