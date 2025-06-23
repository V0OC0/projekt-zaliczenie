#!/bin/bash

echo ">>> Buduję aplikację..."
pyinstaller --onefile kalkulator.py

echo ">>> Przenoszę do katalogu deploy/"
mkdir -p deploy
cp dist/kalkulator deploy/  # <- tylko plik binarny, nie katalog build/

echo ">>> Wdrożono aplikację do katalogu deploy/"

