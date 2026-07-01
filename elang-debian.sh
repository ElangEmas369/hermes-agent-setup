#!/bin/bash
# ╔══════════════════════════════════════════╗
# ║  🦅 ELANG — Debian Proot Installer      ║
# ║  Hermes Agent Foundation Layer           ║
# ╚══════════════════════════════════════════╝

clear

echo ""
echo "  ╔══════════════════════════════════════════════╗"
echo "  ║  🦅  ELANG — PENGUASA LANGIT                ║"
echo "  ║  Debian Proot Installer untuk Hermes Agent  ║"
echo "  ╚══════════════════════════════════════════════╝"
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

# === UPDATE TERMUX ===
echo "  📦 [1/5] Update Termux..."
pkg update -y && pkg upgrade -y
echo "  ✅ Termux updated"
echo ""

# === INSTALL PROOT-DISTRO ===
echo "  📦 [2/5] Install proot-distro..."
pkg install proot-distro -y
echo "  ✅ proot-distro installed"
echo ""

# === INSTALL DEBIAN ===
echo "  📦 [3/5] Install Debian (proot)..."
echo "  ⏳ Ini akan memakan waktu 5-15 menit..."
echo "  ☕ Ambil kopi dulu~"
echo ""
proot-distro install debian
echo ""
echo "  ✅ Debian installed"
echo ""

# === LOGIN PERTAMA + SETUP ===
echo "  📦 [4/5] Setup Debian environment..."
proot-distro login debian -- bash -c '
apt update -y && apt upgrade -y
apt install -y curl wget git python3 python3-pip nano
echo "  ✅ Debian environment ready"
'
echo ""

# === DONE ===
echo "  ╔══════════════════════════════════════════════╗"
echo "  ║  ✅ Debian Proot — INSTALL SELESAI           ║"
echo "  ║                                              ║"
echo "  ║  📌 NEXT: Masuk ke Debian:                   ║"
echo "  ║     proot-distro login debian                ║"
echo "  ║                                              ║"
echo "  ║  📌 Lalu install Hermes:                     ║"
echo "  ║     git clone https://github.com/             ║"
echo "  ║       ElangEmas369/hermes-agent-setup.git    ║"
echo "  ║     cd hermes-agent-setup                    ║"
echo "  ║     bash elang-hermes.sh                     ║"
echo "  ╚══════════════════════════════════════════════╝"
echo ""