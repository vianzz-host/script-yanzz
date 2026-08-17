#!/bin/bash

# Script ini digunakan untuk memulai bot di dalam screen session
# Dipanggil dari .bashrc atau manual

BOT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$BOT_DIR" || exit 1

# Nama screen session
SESSION_NAME="telegram-bot"

# Cek apakah screen session sudah ada
if screen -list | grep -q "$SESSION_NAME"; then
    echo "✅ Bot sudah berjalan di screen session '$SESSION_NAME'"
else
    echo "⏳ Memulai bot di screen session '$SESSION_NAME'..."
    screen -dmS "$SESSION_NAME" ./run.sh
    echo "✅ Bot berhasil dijalankan di background"
fi