#!/bin/bash

# Warna
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Direktori bot (sesuaikan jika perlu)
BOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_FILE="$BOT_DIR/bot.log"

cd "$BOT_DIR" || { echo -e "${RED}❌ Gagal pindah ke direktori${NC}"; exit 1; }

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}   🤖 TELEGRAM BOT MANAGER${NC}"
echo -e "${GREEN}================================${NC}"

# Fungsi untuk menjalankan bot dengan auto-restart
run_bot() {
    echo -e "${YELLOW}⏳ Menjalankan bot...${NC}"
    while true; do
        echo -e "${BLUE}📱 Bot started at $(date)${NC}" | tee -a "$LOG_FILE"
        node index.js 2>&1 | tee -a "$LOG_FILE"
        
        EXIT_CODE=$?
        echo -e "${RED}❌ Bot mati (exit code: $EXIT_CODE) - Restart dalam 5 detik...${NC}" | tee -a "$LOG_FILE"
        sleep 5
    done
}

# Trap untuk menangkap sinyal (agar bisa dihentikan dengan Ctrl+C)
trap 'echo -e "${GREEN}✅ Bot dihentikan oleh user${NC}"; exit 0' SIGINT SIGTERM

# Jalankan bot
run_bot