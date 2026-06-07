#!/bin/bash

SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/main.py"

if grep -q "alias efn=" ~/.bashrc; then
    echo "EFN alias already exists in ~/.bashrc"
else
    echo "alias efn='python3 $SCRIPT_PATH'" >> ~/.bashrc
    echo "[SUCCESS] EFN language installed successfully!"
    echo "Please restart your terminal or run: source ~/.bashrc"
fi
