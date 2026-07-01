#!/bin/bash
# ╔══════════════════════════════════════════╗
# ║  🦅 ELANG — Hermes Agent Installer      ║
# ║  Full Setup: Provider + Telegram + Bot   ║
# ╚══════════════════════════════════════════╝

clear

echo ""
echo "  ╔══════════════════════════════════════════════════╗"
echo "  ║                                                  ║"
echo "  ║   🦅  ELANG HERMES — AGENT INSTALLER             ║"
echo "  ║   Dari nol sampai agent AI kamu jalan            ║"
echo "  ║                                                  ║"
echo "  ╚══════════════════════════════════════════════════╝"
echo ""

# === PASSWORD CHECK ===
read -sp "  🔐 Masukan password: " PASS
echo ""

if [ "$PASS" != "elang" ]; then
    echo ""
    echo "  ❌ PASSWORD SALAH!"
    echo "  Password default: elang"
    exit 1
fi

echo "  ✅ Password benar!"
echo ""

# === CHECK ENVIRONMENT ===
echo "  🔍 [1/8] Cek environment..."
if ! command -v python3 &> /dev/null; then
    echo "  ❌ Python3 tidak ditemukan!"
    echo "  📌 Jalankan dulu: apt install python3 python3-pip -y"
    exit 1
fi
echo "  ✅ Python3: $(python3 --version)"
echo ""

# === INSTALL HERMES AGENT ===
echo "  📦 [2/8] Clone Hermes Agent..."
if [ -d "hermes-agent" ]; then
    echo "  ⚠️  Folder hermes-agent sudah ada, skip clone..."
    cd hermes-agent
else
    git clone https://github.com/NousResearch/hermes-agent.git
    cd hermes-agent
fi
echo "  ✅ Hermes Agent cloned"
echo ""

# === INSTALL DEPENDENCIES ===
echo "  📦 [3/8] Install Python dependencies..."
echo "  ⏳ Ini akan memakan waktu 5-10 menit..."
pip install -e . 2>/dev/null
echo "  ✅ Dependencies installed"
echo ""

# === SETUP HERMES ===
echo "  ⚙️  [4/8] Setup Hermes..."
echo "  📌 Ikuti rekomendasi default dari Hermes"
echo "  📌 Untuk testing, pilih OpenRouter atau provider pertama"
echo ""
hermes setup
echo ""
echo "  ✅ Hermes setup selesai"
echo ""

# === CONFIG ENV ===
echo "  ⚙️  [5/8] Setup environment..."
ENV_FILE="/root/.hermes/.env"
mkdir -p /root/.hermes

if [ ! -f "$ENV_FILE" ]; then
    cat > "$ENV_FILE" << 'ENVEOF'
# ╔══════════════════════════════════════╗
# ║  🦅 ELANG — Hermes Environment      ║
# ╚══════════════════════════════════════╝

# Telegram Bot Token (dari @BotFather)
TELEGRAM_BOT_TOKEN=

# User ID Telegram yang diizinkan
TELEGRAM_ALLOWED_USERS=

# Environment: local
TERMINAL_ENV=local
ENVEOF
    echo "  ✅ .env template created"
else
    echo "  ⚠️  .env sudah ada, skip..."
fi
echo ""

# === OPEN .ENV ===
echo "  📝 [6/8] Edit .env..."
echo ""
echo "  ┌─────────────────────────────────────────┐"
echo "  │  ISI .env DENGAN DATA KAMU:             │"
echo "  │                                         │"
echo "  │  TELEGRAM_BOT_TOKEN=123456:ABC...       │"
echo "  │  TELEGRAM_ALLOWED_USERS=123456789       │"
echo "  │  TERMINAL_ENV=local                     │"
echo "  │                                         │"
echo "  │  📌 Token bot: dari @BotFather          │"
echo "  │  📌 User ID: dari @userinfobot          │"
echo "  │  📌 User ID BUKAN username!             │"
echo "  └─────────────────────────────────────────┘"
echo ""
nano "$ENV_FILE"
echo "  ✅ .env saved"
echo ""

# === CREATE DIRECTORIES ===
echo "  📁 [7/8] Setup directories..."
mkdir -p /root/.hermes/secrets
mkdir -p /root/.hermes/scripts
mkdir -p /root/.hermes/data
echo "  ✅ Directories ready"
echo ""

# === DONE ===
echo "  ╔══════════════════════════════════════════════════╗"
echo "  ║                                                  ║"
echo "  ║   ✅  INSTALASI SELESAI!                         ║"
echo "  ║                                                  ║"
echo "  ║   📌 START HERMES:                               ║"
echo "  ║      hermes gateway                              ║"
echo "  ║                                                  ║"
echo "  ║   📌 Tunggu 1-5 menit sampai muncul:             ║"
echo "  ║      Hermes running...                           ║"
echo "  ║                                                  ║"
echo "  ║   📌 Test di Telegram:                           ║"
echo "  ║      "Halo, siapa kamu?"                         ║"
echo "  ║                                                  ║"
echo "  ║   📌 BOT FATHER (bikin bot):                     ║"
echo "  ║      https://t.me/BotFather                      ║"
echo "  ║                                                  ║"
echo "  ║   📌 USER INFO (cek user ID):                    ║"
echo "  ║      https://t.me/userinfobot                    ║"
echo "  ║                                                  ║"
echo "  ╚══════════════════════════════════════════════════╝"
echo ""