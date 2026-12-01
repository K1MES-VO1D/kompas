#!/data/data/com.termux/files/usr/bin/sh
# Installeert en start het kompas in Termux: curl -fsSL <raw-url>/install.sh | sh
set -e

REPO="K1MES-VO1D/kompas"
BRANCH="main"
DIR="$HOME/kompas"
PORT="${PORT:-8080}"
RAW="https://raw.githubusercontent.com/$REPO/$BRANCH"

command -v python >/dev/null 2>&1 || { pkg update -y && pkg install -y python; }
command -v curl >/dev/null 2>&1 || pkg install -y curl

mkdir -p "$DIR"
curl -fsSL "$RAW/index.html" -o "$DIR/index.html"

cat > "$DIR/start.sh" <<EOF
#!/data/data/com.termux/files/usr/bin/sh
cd "$DIR" && exec python -m http.server $PORT --bind 127.0.0.1
EOF
chmod +x "$DIR/start.sh"

echo
echo "Klaar! Start het kompas met:  ~/kompas/start.sh"
echo "Open daarna in Chrome:        http://localhost:$PORT"
echo "(localhost is nodig voor sensor- en locatietoegang)"
echo

if [ "${NO_START:-0}" != "1" ]; then
  exec "$DIR/start.sh"
fi
