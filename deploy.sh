#!/bin/bash
echo ">>> Buduję aplikację..."
rm -rf dist build __pycache__ *.spec
pyinstaller --onefile kalkulator.py

echo ">>> Przenoszę do katalogu deploy/"
mkdir -p deploy
cp build/kalkulator deploy/app

echo ">>> Wdrożono aplikację do katalogu deploy/"
