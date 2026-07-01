# 🦅 Hermes Agent — Complete Setup Guide

> **Dari nol sampai agent AI fully operational. Trading, research, automation — semua dalam satu agent.**

---

## 📋 Apa itu Hermes Agent?

AI agent dari **Nous Research** yang terhubung ke Telegram. Bisa:
- Chat & eksekusi perintah via Telegram
- **Trading crypto** otomatis (MEXC Futures)
- Web scraping & research
- **Multi-provider AI** (NVIDIA FREE, Venice, DeepSeek, OpenAI, Claude)
- Cron job otomatis 24/7
- Farming akun, proxy, API key hunting

---

## ⚡ Quick Start (3 menit)

```bash
git clone https://github.com/ElangEmas369/hermes-agent-setup.git
cd hermes-agent-setup
bash setup.sh
```

---

## 📦 1. INSTALL — Dari Nol

### Prerequisites
- Linux server (Ubuntu/Debian recommended)
- Python 3.10+
- Git

### Step-by-step

```bash
# 1. Update sistem
apt update && apt upgrade -y

# 2. Install dependencies
apt install -y python3 python3-pip git curl

# 3. Clone Hermes Agent
git clone https://github.com/NousResearch/hermes-agent.git
cd hermes-agent

# 4. Install
pip install -e .

# 5. Setup awal
hermes setup
```

---

## 🔑 2. PROVIDER — Pilih Model AI

### A. NVIDIA NIM (GRATIS — Recommended!)

```bash
# 1. Daftar: https://build.nvidia.com
# 2. Login → API Keys → Generate Key → Copy nvapi-...

# 3. Setup
hermes config set model.provider custom:nvidia
hermes config set model.base_url https://integrate.api.nvidia.com/v1
hermes config set model.api_key nvapi-YOUR_KEY
hermes config set model.default deepseek-ai/deepseek-v4-flash
```

**Models gratis NVIDIA:**
| Model | Keunggulan |
|-------|-----------|
| `deepseek-ai/deepseek-v4-flash` | Fast, powerful, general purpose |
| `minimaxai/minimax-m3` | Multimodal (text + image) |
| `qwen/qwen3.5-397b-a17b` | 397B parameter monster |
| `moonshotai/kimi-k2.6` | Reasoning & logic |
| `z-ai/glm-5.2` | GLM terbaru |

### B. Venice AI

```bash
# Daftar: https://venice.ai/chat?ref=7kmLD9
# Settings → API Keys → Generate

hermes config set model.provider custom:venice
hermes config set model.base_url https://api.venice.ai/api/v1
hermes config set model.api_key VENICE_KEY
hermes config set model.default claude-sonnet-4
```

### C. DeepSeek via Dahono

```bash
hermes config set model.provider custom:dahono
hermes config set model.base_url https://gateway.dahono.com/v1
hermes config set model.api_key YOUR_KEY
hermes config set model.default deepseek-v4-pro
```

### D. OpenAI

```bash
hermes config set model.provider openai
hermes config set model.api_key sk-YOUR_KEY
hermes config set model.default gpt-4o
```

### E. OpenRouter (fallback)

```bash
hermes config set model.provider openrouter
hermes config set model.api_key YOUR_KEY
hermes config set model.default anthropic/claude-sonnet-4
```

### Verifikasi

```bash
hermes test model
# Harus return: "✅ Model working"
```

---

## 📱 3. TELEGRAM — Hubungkan Agent

```bash
# 1. Buka Telegram → cari @BotFather
# 2. Kirim: /newbot
# 3. Isi nama bot: "Elang Agent"
# 4. Isi username: "elang_bot" (harus unik)
# 5. BotFather kasih TOKEN — copy!

# 6. Setup di Hermes
nano ~/.hermes/.env
```

Isi `.env`:
```env
BOT_TOKEN=735xxxxxx:AAHxxxxxxxxxxxxxxxxxxxxxxx
```

```bash
# 7. Connect Telegram
hermes setup telegram

# 8. Start agent
hermes start
```

**Cek di Telegram:** kirim `/start` ke bot kamu → harus reply!

---

## 💰 4. TRADING — MEXC Futures Setup

### A. Bikin API Key MEXC

```
1. Buka https://www.mexc.com → Login
2. Profile → API Management
3. Create API Key
4. Centang: Futures Trade (Read + Write)
5. JANGAN centang: Withdraw, Spot Transfer
6. No IP restriction (biar bisa dari mana aja)
7. Copy API Key + Secret Key
```

### B. Simpan Key

```bash
mkdir -p ~/.hermes/secrets
echo "mx0vgl..." > ~/.hermes/secrets/mexc_api_key.txt
echo "a18962..." > ~/.hermes/secrets/mexc_secret_key.txt
chmod 600 ~/.hermes/secrets/mexc_*
```

### C. Cek Balance

```bash
hermes skill load mexc-futures-api
# Agent akan cek balance otomatis
```

### D. Trading Strategi

**SURVIVAL v3 Scalp ($5-100):**
- 25× leverage, 25% margin
- SL 0.4%, TP 0.8%
- R:R 1:2
- 1 posisi per waktu

**TRANSITION ($100-1K):**
- 20× leverage, 15% margin
- SL 0.25%, TP 0.5%

**PRESERVATION ($1K+):**
- 5× leverage, 8% margin
- SL 0.4%, TP 0.8%

---

## ⏰ 5. CRON — Otomatisasi 24/7

```bash
# Monitor balance setiap 30 menit
hermes cron create "Cek MEXC balance + posisi" --schedule "every 30m"

# Daily report jam 23:00 UTC
hermes cron create "Generate daily trading report" --schedule "0 23 * * *"

# Health check setiap 5 menit
hermes cron create "Cek bot health + restart if down" --schedule "every 5m"
```

---

## 🧠 6. SKILLS — Muat Kemampuan

```bash
# Trading skills
hermes skill load trading-setup-all-tier
hermes skill load mexc-futures-api

# Cognitive framework
hermes skill load elang-cognitive-framework

# Research
hermes skill load research

# Browser automation
hermes skill load browser-agent
```

---

## ✅ 7. VERIFIKASI — Cek Semua

```bash
# 1. Provider
hermes test model

# 2. Telegram
# Kirim "ping" ke bot → harus reply

# 3. MEXC
hermes skill load mexc-futures-api
# Agent cek balance → harus tampil

# 4. Cron
hermes cron list
# Harus ada 3+ jobs active

# 5. Skills
hermes skill list
# Harus ada 5+ skills loaded
```

---

## 🚀 8. GO LIVE

```bash
# Start agent
hermes start

# Kirim ke bot Telegram:
# "Cek balance MEXC"
# "Scan market, cari setup trading"
# "Buat daily report"
```

---

## 📁 Struktur File

```
~/.hermes/
├── .env                    # BOT_TOKEN + config
├── config.yaml             # Model, provider, tools
├── secrets/                # API keys (secure)
│   ├── mexc_api_key.txt
│   ├── mexc_secret_key.txt
│   └── github_token.txt
├── skills/                 # Kemampuan agent
├── scripts/                # Automation scripts
├── memory/                 # Persistent memory
└── data/                   # State, backups
```

---

## 🛠️ Troubleshooting

| Masalah | Solusi |
|---------|--------|
| Model provider failed | Cek `hermes test model` → ganti provider |
| Telegram no reply | Cek BOT_TOKEN di `.env` → restart `hermes start` |
| MEXC 700007 | Key cuma futures — itu normal, spot butuh permission terpisah |
| MEXC 404 | Pakai `api.mexc.com` BUKAN `contract.mexc.com` |
| Cron job error | Cek `hermes cron list` → run manual → cek log |
| write_file truncate | Jangan pakai `f.read().strip()` — tulis via terminal heredoc |

---

## 🔗 Links

- Hermes Agent: https://github.com/NousResearch/hermes-agent
- NVIDIA NIM (FREE): https://build.nvidia.com
- Venice AI: https://venice.ai/chat?ref=7kmLD9
- MEXC: https://www.mexc.com

---

*Dibuat oleh ElangEmas369 — Gas terus! 🦅*