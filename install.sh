#!/data/data/com.termux/files/usr/bin/bash

clear

echo "================================"
echo "   JR SCRIPT INSTALLER v2.2.5"
echo "================================"
echo

if [ ! -d "/data/data/com.termux" ]; then
    echo "Error: Termux not detected"
    exit 1
fi

echo "[1/6] Storage setup..."
termux-setup-storage
sleep 2

echo "[2/6] Installing packages..."
pkg install wget unzip python -y

echo "[3/6] Library path..."
grep -q "LD_LIBRARY_PATH" ~/.bashrc || echo 'export LD_LIBRARY_PATH=/data/data/com.termux/files/usr/lib:$LD_LIBRARY_PATH' >> ~/.bashrc
export LD_LIBRARY_PATH=/data/data/com.termux/files/usr/lib:$LD_LIBRARY_PATH

echo "[4/6] Downloading..."
cd "$HOME" || exit 1

rm -f "$HOME/jrscanv2.zip"
rm -f "$HOME/jrscanv2"

wget -O "$HOME/jrscanv2.zip" \
"https://github.com/jrazaque/jrscan-release/releases/latest/download/jrscanv2.zip"

if [ ! -f "$HOME/jrscanv2.zip" ]; then
    echo "Error: Download failed"
    exit 1
fi

echo "[5/6] Extracting..."
unzip -o "$HOME/jrscanv2.zip" -d "$HOME"

if [ ! -f "$HOME/jrscanv2" ]; then
    echo "Error: jrscanv2 was not found after extraction"
    exit 1
fi

chmod +x "$HOME/jrscanv2"

echo "[6/6] Installing command..."
cp "$HOME/jrscanv2" "$PREFIX/bin/jrscanv2"
chmod +x "$PREFIX/bin/jrscanv2"

# Purana alias agar ho to hata dein
unalias jrscanv2 2>/dev/null
sed -i '/alias jrscanv2=/d' ~/.bashrc 2>/dev/null

rm -f "$HOME/jrscanv2" "$HOME/jrscanv2.zip"
hash -r 2>/dev/null || true

echo
echo "================================"
echo "   INSTALLATION COMPLETE ✅"
echo "================================"
echo
echo "Run: jrscanv2"
echo
echo "First time:"
echo "  1. Tool will show Device ID / HWID"
echo "  2. Copy it"
echo "  3. Send to @jrazaque on Telegram"
echo "  4. Get your key"
echo "  5. Paste key → Activate"
echo

read -p "Press Enter to run..."

exec "$PREFIX/bin/jrscanv2"
