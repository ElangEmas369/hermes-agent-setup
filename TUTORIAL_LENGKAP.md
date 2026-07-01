# 🦅 FULL TUTORIAL HERMES AGENT — ELANG VERSION

> **Dari HP Android sampai Agent AI kamu jalan di Telegram.**
> **Untuk orang awam. Ikuti langkah demi langkah.**

---

## 📥 BAGIAN 1 — INSTALL TERMUX + DEBIAN

### Perintah Termux:

```bash
pkg update -y
pkg install git -y
git clone https://github.com/ElangEmas369/hermes-agent-setup.git
cd hermes-agent-setup
chmod +x elang-debian.sh
./elang-debian.sh
```

### Sampai masuk ke opsi password

Masukan password: **elang**

Tunggu instalasi Debian selesai.
⚠️ Proses ini 5-15 menit. Jangan tutup Termux.

### Kalo instalasi selesai, lanjut ketik perintah:

```bash
proot-distro login debian
```

Jika `$` berubah jadi → `root@localhost:~#`

**Debian berhasil di install! 🎉**

---

## 🤖 BAGIAN 2 — INSTALL HERMES AGENT

### Lanjut git ulang di Debian dan install Hermes:

```bash
git clone https://github.com/ElangEmas369/hermes-agent-setup.git
cd hermes-agent-setup
chmod +x elang-hermes.sh
./elang-hermes.sh
```

Masukan password: **elang**

Tunggu sampai instalasi selesai dengan tanda masuk **setup hermes**.

> ⚠️ **Harap dikondisikan jaringannya sebaik mungkin agar tidak terjadi error yang tidak diinginkan.**

---

## ⚙️ BAGIAN 3 — SETUP HERMES

### Setup Hermes:

- **Pilihan ikuti saran/rekomendasi dari Hermes**
- Untuk testing pilih **OpenRouter** atau pilihan pertama dari platform Hermes

Setup sampai selesai — tanda akan muncul → `root@localhost:`

### Lalu edit .env:

```bash
nano /root/.hermes/.env
```

**Tekan:** `CTRL + END` (End yang di atas keyboard)

Lalu tambahkan ini:

```env
TELEGRAM_BOT_TOKEN=***
TELEGRAM_ALLOWED_USERS=*** TERMINAL_ENV=local
```

**Isi sesuai punya kalian:**

- `TELEGRAM_BOT_TOKEN=` → isi token bot dari @BotFather
- `TELEGRAM_ALLOWED_USERS=` → isi dengan **User ID** Telegram kalian
- **User ID BUKAN username!** (cek di @userinfobot)

Jika sudah tekan: **CTRL + X** lalu **Y** lalu **ENTER**

---

## 📱 BAGIAN 4 — BIKIN BOT TELEGRAM

### Buka Telegram:

1. **Cari @BotFather** → https://t.me/BotFather
2. Buat **newbot**
3. Buat nama, buat username (wajib pakai `_bot` atau `bot`)
   - Contoh: `ElangAgent_bot` / `ElangAgentbot`
4. Ambil **token bot** nya
   - Contoh token: `1234567890:ABCdeFGh_iJkLmn`

### Cari User ID:

1. **Cari @userinfobot** → https://t.me/userinfobot
2. Klik **Start**
3. Bot akan kirim info — **copy User ID** (angka, contoh: `7499808632`)

### Masukin ke .env:

```bash
nano /root/.hermes/.env
```

Isi:
```env
TELEGRAM_BOT_TOKEN=*** ALLOWED_USERS=*** TERMINAL_ENV=local
```

---

## 🚀 BAGIAN 5 — START HERMES

### Ketik perintah:

```bash
hermes gateway
```

Tunggu 1-5 menit sampai muncul `Hermes running...`

Tergantung jaringan kalian.

### Test di Telegram:

Kirim ke bot kamu:
```
Halo siapa kamu
```

**Jika bot sudah balas — SELAMAT! Hermes kamu sudah terpasang! 🦅**

---

## ⚠️ CATATAN PENTING

### BEDAKAN Termux Line vs Debian Line!

| Status | Perintah |
|--------|----------|
| **TERMUX LINE** (`$`) | Wajib masuk Debian dulu |
| | `proot-distro login debian` |
| | Lalu `hermes gateway` |
| **DEBIAN LINE** (`root@localhost:~#`) | Langsung jalankan |
| | `hermes gateway` |

### Cara lihat status:

```
$                    → TERMUX LINE (masuk debian dulu)
root@localhost:~#    → DEBIAN LINE (gas langsung)
```

---

## 🔄 RESTART SETELAH HP MATI

```bash
# 1. Buka Termux
# 2. Masuk Debian
proot-distro login debian

# 3. Start Hermes
hermes gateway
```

---

## 📋 RINGKASAN SEMUA PERINTAH

```bash
# === TERMUX LINE ===
pkg update -y
pkg install git -y
git clone https://github.com/ElangEmas369/hermes-agent-setup.git
cd hermes-agent-setup
chmod +x elang-debian.sh
./elang-debian.sh
# Password: elang

# === SETELAH DEBIAN INSTALL ===
proot-distro login debian

# === DEBIAN LINE ===
git clone https://github.com/ElangEmas369/hermes-agent-setup.git
cd hermes-agent-setup
chmod +x elang-hermes.sh
./elang-hermes.sh
# Password: elang

# === SETUP .ENV ===
nano /root/.hermes/.env
# Isi: TELEGRAM_BOT_TOKEN + TELEGRAM_ALLOWED_USERS + TERMINAL_ENV=local

# === START ===
hermes gateway
```

---

## 🆘 TROUBLESHOOTING

| Masalah | Solusi |
|---------|--------|
| **Password salah** | Password default: `elang` |
| **proot-distro not found** | `pkg install proot-distro -y` |
| **git not found** | `pkg install git -y` (Termux) / `apt install git -y` (Debian) |
| **pip not found** | `apt install python3-pip -y` |
| **Bot tidak reply** | Cek token di `.env`, pastikan sudah diisi |
| **User ID salah** | Cek di @userinfobot, BUKAN username |
| **hermes: command not found** | Pastikan di Debian line, bukan Termux line |

---

## 🔗 LINKS PENTING

- **Repo GitHub:** https://github.com/ElangEmas369/hermes-agent-setup
- **BotFather:** https://t.me/BotFather
- **UserInfo Bot:** https://t.me/userinfobot
- **Hermes Agent:** https://github.com/NousResearch/hermes-agent

---

*🦅 ELANG — Penguasa Langit. Gas terus!*