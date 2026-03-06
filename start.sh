#!/bin/bash
# Open Typeless - Launch script

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

if [ ! -d "venv" ]; then
    echo "Please run ./install.sh first."
    exit 1
fi

./venv/bin/python voicetype.py
