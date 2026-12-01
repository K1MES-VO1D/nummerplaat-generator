#!/data/data/com.termux/files/usr/bin/bash
# Installeert en start de nummerplaat-generator in Termux.
# Gebruik: bash install-termux.sh [poort]
set -e

REPO="https://github.com/K1MES-VO1D/nummerplaat-generator.git"
DIR="$HOME/nummerplaat-generator"
PORT="${1:-8080}"

pkg update -y
pkg install -y git python

if [ -d "$DIR/.git" ]; then
  git -C "$DIR" pull --ff-only
else
  git clone "$REPO" "$DIR"
fi

cat > "$DIR/start.sh" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
cd "$DIR"
termux-wake-lock 2>/dev/null || true
exec python -m http.server $PORT
EOF
chmod +x "$DIR/start.sh"

echo
echo "Klaar! Start de server met: $DIR/start.sh"
echo "Open op deze telefoon: http://localhost:$PORT"
echo "Of op je netwerk:      http://<ip-van-telefoon>:$PORT  (ip zien: ifconfig)"
echo
exec "$DIR/start.sh"
