#!/bin/bash
# Open Typeless - Installation script

set -e

DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "================================"
echo "  Open Typeless - Install"
echo "================================"

# Check Python3
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python 3 is required. Please install it first."
    exit 1
fi

# Create virtual environment
if [ ! -d "venv" ]; then
    echo "[1/3] Creating virtual environment..."
    python3 -m venv venv
else
    echo "[1/3] Virtual environment already exists"
fi

# Install dependencies
echo "[2/3] Installing dependencies..."
./venv/bin/pip install -r requirements.txt -q

# Check config
echo "[3/3] Checking configuration..."
if [ ! -f "config.yaml" ]; then
    cp config.example.yaml config.yaml
    echo ""
    echo "================================================"
    echo "  config.yaml created from config.example.yaml"
    echo "  Please edit config.yaml and add your API key."
    echo "  Or set: export VOICETYPE_API_KEY=your-key-here"
    echo "================================================"
elif grep -q 'api_key: ""' config.yaml 2>/dev/null; then
    echo ""
    echo "================================================"
    echo "  API key not set in config.yaml!"
    echo "  Edit config.yaml or set VOICETYPE_API_KEY env var."
    echo "================================================"
fi

echo ""
echo "Done! Run ./start.sh to launch."
echo ""
