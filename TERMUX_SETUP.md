# 📱 Hermes Agent — Setup dari HP Android (Termux)

> **Panduan untuk orang AWAM. Dari download Termux sampai agent jalan.**
> **Tidak perlu laptop. Tidak perlu ngoding. Ikuti langkah demi langkah.**

---

## ⚠️ PENTING — Baca Dulu

- **Termux dari Play Store = BUGGY.** Download dari F-Droid.
- **Butuh koneksi internet stabil.**
- **HP Android 7.0 ke atas.**
- **Total waktu: 15-30 menit.**

---

## 📥 BAGIAN 1 — Download & Install Termux

### Langkah 1: Download Termux

```
1. Buka browser HP kamu (Chrome / Firefox)
2. Kunjungi: https://f-droid.org
3. Cari aplikasi "Termux"
4. Klik "Download APK"
5. Tunggu selesai download
```

> **ALTERNATIF:** Buka langsung https://f-droid.org/repo/com.termux_118.apk

### Langkah 2: Install Termux

```
1. Buka file APK yang sudah di-download
2. HP akan muncul peringatan "Install from unknown source"
3. Klik "Settings" → Aktifkan "Allow from this source"
4. Klik "Install"
5. Tunggu sampai selesai
```

### Langkah 3: Buka Termux

```
1. Cari icon Termux di layar HP
2. Klik untuk membuka
3. Akan muncul layar hitam dengan tulisan hijau
4. Ini adalah TERMINAL — tempat kita mengetik perintah
```

> **Tampilan pertama:** Layar hitam, ada tulisan `$` di pojok kiri. Itu tempat kamu mengetik.

---

## ⌨️ BAGIAN 2 — Setup Dasar Termux

### Cara mengetik di Termux

- **Ketik perintah** seperti chat biasa
- **Tekan ENTER** untuk menjalankan
- Kalau salah ketik, tekan **BACKSPACE** untuk hapus
- **JANGAN tutup aplikasi** saat sedang proses

### Langkah 4: Update Termux

**Ketik perintah ini satu per satu.** Tekan ENTER setelah setiap baris.

```bash
pkg update
```

> Akan muncul pertanyaan "Do you want to continue? [Y/n]"
> **Ketik:** `y` lalu ENTER

```bash
pkg upgrade
```

> Muncul "Do you want to continue?" lagi
> **Ketik:** `y` lalu ENTER

> ⏳ **Tunggu 2-5 menit.** Akan banyak tulisan bergulir. Itu normal.

### Langkah 5: Install Tools Dasar

```bash
pkg install python git curl wget openssh -y
```

> ⏳ **Tunggu 3-5 menit.**

### Langkah 6: Beri Akses Penyimpanan

```bash
termux-setup-storage
```

> Akan muncul popup "Allow Termux to access photos, media, and files?"
> **Klik "Allow"**

---

## 🤖 BAGIAN 3 — Install Hermes Agent

### Langkah 7: Clone (Download) Hermes Agent

```bash
cd ~
git clone https://github.com/NousResearch/hermes-agent.git
```

> ⏳ **Tunggu 1-2 menit.**

### Langkah 8: Masuk ke Folder Hermes

```bash
cd hermes-agent
```

### Langkah 9: Install Python Dependencies

```bash
pip install -e .
```

> ⏳ **Tunggu 5-10 menit.** Banyak tulisan bergulir. Normal.

### Langkah 10: Setup Awal

```bash
hermes setup
```

> Ikuti instruksi yang muncul di layar.

---

## 🔑 BAGIAN 4 — Pilih Model AI (GRATIS)

### Opsi A: NVIDIA NIM (GRATIS — PALING MUDAH)

```
1. Buka browser HP
2. Kunjungi: https://build.nvidia.com
3. Klik "Sign Up" → daftar pakai email
4. Setelah login, klik "API Keys"
5. Klik "Generate Key"
6. COPY kode yang muncul (diawali "nvapi-")
```

**Kembali ke Termux, ketik:**

```bash
hermes config set model.provider custom:nvidia
hermes config set model.base_url https://integrate.api.nvidia.com/v1
hermes config set model.api_key nvapi-PASTE_KODE_KAMU_DISINI
hermes config set model.default deepseek-ai/deepseek-v4-flash
```

### Opsi B: Venice AI (GRATIS — ADA LIMIT)

```
1. Buka browser
2. Kunjungi: https://venice.ai/chat?ref=7kmLD9
3. Daftar → Login → Settings → API Keys
4. Generate key → COPY
```

**Kembali ke Termux:**

```bash
hermes config set model.provider custom:venice
hermes config set model.base_url https://api.venice.ai/api/v1
hermes config set model.api_key PASTE_KODE_KAMU
hermes config set model.default claude-sonnet-4
```

### Test Model

```bash
hermes test model
```

> Kalau muncul "✅ Model working" = **BERHASIL!**
> Kalau error, cek lagi API key-nya.

---

## 📱 BAGIAN 5 — Hubungkan ke Telegram

### Langkah 11: Bikin Bot Telegram

```
1. Buka Telegram di HP
2. Cari kontak: @BotFather
3. Klik "Start"
4. Kirim pesan: /newbot
5. BotFather tanya: "Alright, a new bot. How are we going to call it?"
6. Ketik nama bot kamu, contoh: "Elang Agent"
7. BotFather tanya: "Good. Now let's choose a username"
8. Ketik username, contoh: "elang_agent_bot" (harus diakhiri "bot")
9. BotFather akan kasih TOKEN — panjang, contoh:
   735xxxxxxx:AAHxxxxxxxxxxxxxxxxxxxx
10. COPY token ini!
```

### Langkah 12: Masukin Token ke Hermes

```bash
nano ~/.hermes/.env
```

> Akan muncul text editor. **Isi seperti ini:**

```env
BOT_TOKEN=735xxxxxxx:AAHxxxxxxxxxxxx
```

> Cara menyimpan:
> 1. **Tekan** `CTRL + X` (tombol volume bawah + X di keyboard Termux)
> 2. Muncul "Save modified buffer?" → **Ketik** `Y`
> 3. Muncul "File Name to Write" → **Tekan ENTER**

### Langkah 13: Connect Telegram

```bash
hermes setup telegram
```

### Langkah 14: Start Agent

```bash
hermes start
```

> ⏳ Agent akan mulai berjalan. Biarkan tetap terbuka.
> **JANGAN tutup Termux!**

---

## ✅ BAGIAN 6 — Tes Agent Kamu

### Langkah 15: Kirim Pesan ke Bot

```
1. Buka Telegram
2. Cari bot kamu (username yang tadi dibuat, contoh: @elang_agent_bot)
3. Kirim pesan: "Halo"
4. Bot harus reply!
```

### Coba perintah:

```
"Jam berapa sekarang?"
"Cek status system"
"Apa itu Hermes Agent?"
```

---

## 💰 BAGIAN 7 — Setup Trading (OPSIONAL)

### Langkah 16: Bikin API Key MEXC

```
1. Buka browser → https://www.mexc.com
2. Login / Daftar
3. Profile → API Management
4. "Create API Key"
5. Centang: "Futures Trade"
6. NO IP restriction
7. COPY API Key + Secret Key
```

### Langkah 17: Simpan Key

```bash
mkdir -p ~/.hermes/secrets
echo "mx0_PASTE_API_KEY" > ~/.hermes/secrets/mexc_api_key.txt
echo "PASTE_SECRET_KEY" > ~/.hermes/secrets/mexc_secret_key.txt
```

### Langkah 18: Cek Balance

```
Kirim ke bot Telegram: "Cek balance MEXC"
```

---

## 🔄 BAGIAN 8 — Biar Tetap Jalan (Background)

Termux akan mati kalau HP kamu mati atau aplikasi ditutup. Biar tetap jalan:

### Cara 1: Termux:Boot (auto-start)

```bash
pkg install termux-boot -y
```

> Buka aplikasi **Termux:Boot** (download dari F-Droid)
> Agent akan auto-start saat HP nyala.

### Cara 2: Termux:Widget (quick launch)

```bash
pkg install termux-api -y
```

> Tambah widget Termux di homescreen
> Satu klik untuk start agent.

---

## ❌ BAGIAN 9 — Troubleshooting

| Masalah | Solusi |
|---------|--------|
| **"pkg: command not found"** | Termux belum terinstall benar. Install ulang dari F-Droid |
| **"pip: command not found"** | Ketik: `pkg install python -y` |
| **"Model provider failed"** | Cek API key. Ketik: `hermes test model` |
| **Bot Telegram tidak reply** | Cek token di `.env`. Ketik: `cat ~/.hermes/.env` |
| **Termux tertutup sendiri** | Normal di beberapa HP. Buka lagi, ketik: `hermes start` |
| **"storage permission denied"** | Ketik ulang: `termux-setup-storage` |
| **Proses stuck / macet** | Tekan `CTRL + C` untuk berhenti, lalu ulangi perintah |

---

## 📋 RINGKASAN — Semua Perintah

```bash
# === SETUP AWAL ===
pkg update && pkg upgrade -y
pkg install python git curl wget -y
termux-setup-storage

# === INSTALL HERMES ===
cd ~
git clone https://github.com/NousResearch/hermes-agent.git
cd hermes-agent
pip install -e .
hermes setup

# === PROVIDER (NVIDIA GRATIS) ===
hermes config set model.provider custom:nvidia
hermes config set model.base_url https://integrate.api.nvidia.com/v1
hermes config set model.api_key nvapi-KAMU
hermes config set model.default deepseek-ai/deepseek-v4-flash

# === TELEGRAM ===
nano ~/.hermes/.env
# Isi: BOT_TOKEN=735xxx:AAHxxx
hermes setup telegram

# === START ===
hermes start
```

---

## 🎯 KAMU SUDAH PUNYA

- ✅ AI Agent sendiri di Telegram
- ✅ Bisa chat, tanya apa aja
- ✅ Bisa trading crypto (kalau setup MEXC)
- ✅ Bisa research, scraping, automation
- ✅ Jalan 24/7 (kalau HP nyala)

---

## 🆘 MASIH BINGUNG?

```
1. Baca ulang dari Langkah 1
2. Pastikan tidak ada yang terlewat
3. Kirim pesan ke: @Elangemas di Telegram
```

---

*Dibuat untuk orang awam — tanpa perlu ngoding. Gas! 🦅*