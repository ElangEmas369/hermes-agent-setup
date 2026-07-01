# 🦅 Hermes Agent — Setup Guide

## Apa itu Hermes Agent?
AI agent dari Nous Research yang bisa:
- Chat via Telegram/WhatsApp/Discord
- Trading crypto otomatis
- Web scraping & research
- Multi-provider AI (OpenAI, Claude, DeepSeek, dll)
- Cron job otomatis
- Farming account massal

---

## 📦 Install

### 1. Clone repo
```bash
git clone https://github.com/ElangAgent369/hermes-agent-setup.git
cd hermes-agent-setup
```

### 2. Install dependencies
```bash
pip install -r requirements.txt
```

### 3. Setup config
```bash
cp .env.example .env
nano .env
```

**Isi .env:**
```
BOT_TOKEN=your_telegram_bot_token
DEFAULT_MODEL=deepseek-v4-flash
```

---

## 🤖 Providers Setup

### NVIDIA NIM (FREE — Recommended!)
```bash
# 1. Daftar di build.nvidia.com
# 2. Generate API key
# 3. Copy key nvapi-...

hermes config set model.provider custom:nvidia
hermes config set model.base_url https://integrate.api.nvidia.com/v1
hermes config set model.api_key nvapi-YOUR_KEY
hermes config set model.default deepseek-ai/deepseek-v4-flash
```

**Models gratis:**
- `deepseek-ai/deepseek-v4-flash` — Fast & powerful
- `minimaxai/minimax-m3` — Multimodal
- `qwen/qwen3.5-397b-a17b` — 397B param
- `moonshotai/kimi-k2.6` — Reasoning
- `z-ai/glm-5.2` — GLM terbaru

### Venice AI
```bash
# Daftar: venice.ai/chat?ref=7kmLD9
# Models: Claude Opus 4.7, Grok 4.3, Kimi K2.6

hermes config set model.provider custom:venice
hermes config set model.base_url https://api.venice.ai/api/v1
hermes config set model.api_key VENICE_KEY
```

### OpenAI
```bash
hermes config set model.provider openai
hermes config set model.api_key sk-...
```

### DeepSeek (via Dahono)
```bash
hermes config set model.provider custom:dahono
hermes config set model.base_url https://gateway.dahono.com/v1
hermes config set model.default deepseek-v4-pro
```

---

## 📱 Platform Setup

### Telegram
```bash
# 1. Bikin bot via @BotFather
# 2. Dapat BOT_TOKEN
# 3. Masukin ke .env
hermes setup telegram
```

### WhatsApp
```bash
hermes setup whatsapp
```

---

## 🛠️ Commands

```bash
# Start agent
hermes start

# Setup tools
hermes setup tools

# Lihat config
hermes config show

# Test provider
hermes test model

# Cron job
hermes cron create "cek balance" --schedule "every 30m"
```

---

## 💰 Trading Setup

```bash
# Skill trading
hermes skill load trading-setup-all-tier

# Setup MEXC API
# 1. Bikin API key di MEXC (centang semua kecuali withdraw)
# 2. Simpan key & secret
hermes config set trading.mexc_key mx0vgl...
```

### Strategi Survival ($5-100)
- 25× leverage, 25% margin
- SL 0.4%, TP 0.8%
- R:R 1:2, scalp mode

---

## 🚀 Quick Start
```bash
git clone https://github.com/ElangAgent369/hermes-agent-setup.git
cd hermes-agent-setup
bash setup.sh
```

---

*Dibuat oleh ElangAgent369 — Gas!*