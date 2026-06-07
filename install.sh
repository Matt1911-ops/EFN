#!/bin/bash

if ! command -v python3 &> /dev/null; then
    echo "Python3 NOT found. Trying to install it automatically..."
    
    if command -v apt-get &> /dev/null; then
        echo "Detected Ubuntu/Debian system. Installing via apt..."
        sudo apt-get update
        sudo apt-get install -y python3
    elif command -v dnf &> /dev/null; then
        echo "Detected Fedora/RHEL system. Installing via dnf..."
        sudo dnf install -y python3
    else
        echo "[ERROR] Could not detect package manager (apt/dnf)."
        echo "Please install Python 3 manually using your system package manager."
        exit 1
    fi
else
    echo "[OK] Python3 is already installed: $(python3 --version)"
fi

SCRIPT_PATH="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/main.py"

if [ -n "$ZSH_VERSION" ]; then
    CONFIG_FILE="$HOME/.zshrc"
else
    CONFIG_FILE="$HOME/.bashrc"
fi

echo "Installing EFN shortcut..."

if grep -q "alias efn=" "$CONFIG_FILE"; then
    echo "EFN alias is already configured in $CONFIG_FILE."
else
    echo "alias efn='python3 $SCRIPT_PATH'" >> "$CONFIG_FILE"
    echo "[SUCCESS] EFN language shortcut installed successfully!"
    echo "Please reload your terminal configuration by running:"
    echo "source $CONFIG_FILE"
fi
