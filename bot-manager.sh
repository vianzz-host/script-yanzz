#!/bin/bash

# Warna
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

BOT_DIR="$(cd "$(dirname "$0")" && pwd)"
SESSION_NAME="telegram-bot"
LOG_FILE="$BOT_DIR/bot.log"

cd "$BOT_DIR" || { echo -e "${RED}❌ Folder tidak ditemukan!${NC}"; exit 1; }

show_menu() {
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}   🤖 BOT MANAGER${NC}"
    echo -e "${GREEN}================================${NC}"
    echo -e "${BLUE}1.${NC} Start bot"
    echo -e "${BLUE}2.${NC} Stop bot"
    echo -e "${BLUE}3.${NC} Restart bot"
    echo -e "${BLUE}4.${NC} Status bot"
    echo -e "${BLUE}5.${NC} Lihat log (terakhir)"
    echo -e "${BLUE}6.${NC} Lihat log (real-time)"
    echo -e "${BLUE}7.${NC} Clear log"
    echo -e "${RED}0.${NC} Exit"
    echo -e "${GREEN}================================${NC}"
    echo -n "Pilih (0-7): "
    read choice
}

start_bot() {
    if screen -list | grep -q "$SESSION_NAME"; then
        echo -e "${YELLOW}⚠️ Bot sudah berjalan.${NC}"
    else
        echo -e "${YELLOW}⏳ Menjalankan bot...${NC}"
        screen -dmS "$SESSION_NAME" ./run.sh
        sleep 2
        if screen -list | grep -q "$SESSION_NAME"; then
            echo -e "${GREEN}✅ Bot berhasil dijalankan.${NC}"
        else
            echo -e "${RED}❌ Gagal menjalankan bot. Cek log untuk detail.${NC}"
        fi
    fi
}

stop_bot() {
    if screen -list | grep -q "$SESSION_NAME"; then
        echo -e "${YELLOW}⏳ Menghentikan bot...${NC}"
        screen -X -S "$SESSION_NAME" quit
        # Bunuh proses node yang mungkin tersisa
        pkill -f "node index.js" 2>/dev/null
        echo -e "${GREEN}✅ Bot dihentikan.${NC}"
    else
        echo -e "${YELLOW}⚠️ Bot tidak sedang berjalan.${NC}"
    fi
}

status_bot() {
    if screen -list | grep -q "$SESSION_NAME"; then
        echo -e "${GREEN}✅ Bot sedang BERJALAN${NC}"
        echo -e "📱 Screen session: ${BLUE}$SESSION_NAME${NC}"
    else
        echo -e "${RED}❌ Bot sedang BERHENTI${NC}"
    fi
}

show_log() {
    if [ -f "$LOG_FILE" ]; then
        echo -e "${BLUE}📋 20 baris terakhir log:${NC}"
        tail -20 "$LOG_FILE"
    else
        echo -e "${RED}❌ File log tidak ditemukan.${NC}"
    fi
}

tail_log() {
    if [ -f "$LOG_FILE" ]; then
        echo -e "${BLUE}📋 Menampilkan log secara real-time (Ctrl+C untuk keluar)${NC}"
        tail -f "$LOG_FILE"
    else
        echo -e "${RED}❌ File log tidak ditemukan.${NC}"
    fi
}

clear_log() {
    if [ -f "$LOG_FILE" ]; then
        echo -e "${YELLOW}⏳ Menghapus isi log...${NC}"
        > "$LOG_FILE"
        echo -e "${GREEN}✅ Log dibersihkan.${NC}"
    else
        echo -e "${YELLOW}⚠️ Tidak ada file log.${NC}"
    fi
}

# Main loop
while true; do
    show_menu
    case $choice in
        1) start_bot ;;
        2) stop_bot ;;
        3) stop_bot; sleep 2; start_bot ;;
        4) status_bot ;;
        5) show_log ;;
        6) tail_log ;;
        7) clear_log ;;
        0) echo -e "${GREEN}Keluar.${NC}"; exit 0 ;;
        *) echo -e "${RED}❌ Pilihan tidak valid.${NC}" ;;
    esac
    echo ""
    echo -n "Tekan Enter untuk kembali ke menu..."
    read
done