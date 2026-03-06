# Open Typeless

A free, open-source voice-to-text input tool for macOS — a [Typeless](https://typeless.so) alternative.

Press **Fn** to start recording, press again to stop. Your speech is transcribed and automatically pasted at the cursor.

![macOS](https://img.shields.io/badge/macOS-only-blue) ![Python](https://img.shields.io/badge/python-3.9%2B-green) ![License](https://img.shields.io/badge/license-MIT-yellow)

## Features

- **Press Fn to dictate** — toggle recording with a single key press, text is pasted at cursor when done
- **Floating status bar** — shows recording time, transcription and correction progress
- **AI-powered correction** — LLM post-processing fixes homophones, adds punctuation, and cleans up transcription errors
- **Fast & free transcription** — uses Groq's Whisper API (free tier available) for near-instant speech-to-text
- **Fully configurable** — swap models, providers, hotkeys, and correction prompts via `config.yaml`

## How It Works

```
Fn (start) → 🎙 Recording → Fn (stop) → Whisper STT → LLM Correction → 📋 Paste
```

1. **Record** — Press Fn to start, press again to stop
2. **Transcribe** — Audio is sent to Whisper API (Groq)
3. **Correct** — LLM fixes typos and adds punctuation (optional)
4. **Paste** — Result is automatically pasted at your cursor

## Requirements

- macOS 12+ (Monterey or later)
- Python 3.9+
- A [Groq API key](https://console.groq.com/keys) (free tier available)

## Quick Start

```bash
git clone https://github.com/wkwunju/open-typeless.git
cd open-typeless

# Install
./install.sh

# Edit config.yaml and add your Groq API key
# (config.yaml is auto-created from config.example.yaml on first install)

# Run
./start.sh
```

## Configuration

Edit `config.yaml` to customize:

```yaml
api:
  provider: groq
  api_key: "your-groq-api-key"    # or set VOICETYPE_API_KEY env var
  model: "whisper-large-v3-turbo"
  language: "zh"                   # language hint (zh, en, ja, etc.)

correction:
  enabled: true
  model: "moonshotai/kimi-k2-instruct"  # LLM for post-processing
```

### Supported Transcription Providers

Any OpenAI Whisper-compatible API works:

| Provider | Base URL | Models |
|----------|----------|--------|
| **Groq** (default) | `https://api.groq.com/openai/v1` | `whisper-large-v3-turbo`, `whisper-large-v3` |
| **OpenAI** | `https://api.openai.com/v1` | `whisper-1` |
| **Custom** | Set `base_url` in config | Any Whisper-compatible model |

### Supported Correction Models

Any OpenAI chat-compatible API works. Recommended models on Groq:

| Model | Best For |
|-------|----------|
| `moonshotai/kimi-k2-instruct` | Chinese text (32B active params) |
| `openai/gpt-oss-120b` | General / English text |
| `llama-3.3-70b-versatile` | Fast, general purpose |

## macOS Permissions

Open Typeless needs two permissions:

1. **Accessibility** — to detect the Fn key and simulate Cmd+V paste
   *System Settings → Privacy & Security → Accessibility → Enable your terminal app*

2. **Microphone** — to record audio
   *Granted automatically on first use*

> **Tip:** Set *System Settings → Keyboard → "Press 🌐 key to"* → **"Do Nothing"** to prevent the Fn key from triggering the emoji picker.

## Troubleshooting

| Issue | Fix |
|-------|-----|
| `Failed to create event tap` | Grant Accessibility permission to your terminal |
| Fn key doesn't trigger | Set 🌐 key to "Do Nothing" in Keyboard settings |
| Text not pasting | Grant Accessibility permission (needed for Cmd+V simulation) |
| Recording starts but never stops | Re-enable the event tap — the app auto-recovers within 0.5s |

## License

MIT
