#!/usr/bin/env bash
set -euo pipefail

APP_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_FILE="${APP_DIR}/adminlr.php"
PORT="${ADMINLR_PORT:-8080}"

echo "========================================================"
echo "         ADMINLR v1.0.0  |  LAYRAGA OFFICIAL"
echo "    Smart Auto-Detect & Auto-Setup (macOS / Linux)"
echo "========================================================"
echo

if [[ ! -f "${APP_FILE}" ]]; then
  echo "[ERROR] adminlr.php tidak ditemukan di ${APP_DIR}"
  exit 1
fi

find_php() {
  if command -v php >/dev/null 2>&1; then
    command -v php
    return 0
  fi
  for cand in \
    /opt/homebrew/bin/php \
    /usr/local/bin/php \
    /Applications/XAMPP/xamppfiles/bin/php \
    /Applications/MAMP/bin/php/php*/bin/php \
    /opt/lampp/bin/php; do
    if [[ -x "${cand}" ]]; then
      echo "${cand}"
      return 0
    fi
  done
  return 1
}

PHP_BIN="$(find_php || true)"

if [[ -z "${PHP_BIN}" ]]; then
  echo "[INFO] PHP belum terdeteksi di sistem Anda."
  read -r -p "Pasang PHP + ekstensi PDO secara otomatis sekarang? [y/N]: " ANS
  if [[ "${ANS}" =~ ^[Yy]$ ]]; then
    if [[ "$(uname -s)" == "Darwin" ]]; then
      if command -v brew >/dev/null 2>&1; then
        echo "[SETUP] Memasang PHP via Homebrew..."
        brew install php
      else
        echo "[WARN] Homebrew belum terpasang. Pasang dari https://brew.sh lalu jalankan ulang script ini."
        exit 1
      fi
    elif command -v apt-get >/dev/null 2>&1; then
      echo "[SETUP] Memasang PHP + PDO via apt..."
      sudo apt-get update && sudo apt-get install -y php-cli php-mysql php-pgsql php-sqlite3
    elif command -v dnf >/dev/null 2>&1; then
      echo "[SETUP] Memasang PHP + PDO via dnf..."
      sudo dnf install -y php-cli php-mysqlnd php-pgsql php-pdo
    elif command -v pacman >/dev/null 2>&1; then
      echo "[SETUP] Memasang PHP via pacman..."
      sudo pacman -Sy --noconfirm php php-sqlite php-pgsql
    else
      echo "[ERROR] Package manager tidak dikenali. Pasang PHP 8.1+ secara manual."
      exit 1
    fi
    PHP_BIN="$(find_php || true)"
  else
    exit 1
  fi
fi

if [[ -z "${PHP_BIN}" ]]; then
  echo "[ERROR] PHP masih belum terdeteksi."
  exit 1
fi

echo "[OK] PHP terdeteksi: ${PHP_BIN}"
echo "[OK] Ekstensi PDO aktif:"
"${PHP_BIN}" -m | grep -i pdo || echo "  (peringatan: ekstensi PDO belum terlihat)"
echo

# Pilih port kosong
if command -v lsof >/dev/null 2>&1 && lsof -i ":${PORT}" >/dev/null 2>&1; then
  PORT=8088
fi

URL="http://127.0.0.1:${PORT}"
echo "[START] Menjalankan ADMINLR di ${URL}"
echo "[INFO] Tekan Ctrl+C untuk berhenti."
echo

if command -v open >/dev/null 2>&1; then
  (sleep 0.8 && open "${URL}") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 0.8 && xdg-open "${URL}" >/dev/null 2>&1) &
fi

exec "${PHP_BIN}" -S "127.0.0.1:${PORT}" "${APP_FILE}"
