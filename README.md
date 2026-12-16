# Gemini API CLI — Cloud Workspace

A ready-to-configure GitHub Codespaces workspace for the official
[Google Gemini API CLI](https://github.com/google-gemini/gemini-api-cli).

This repository contains setup files only; it does not copy or modify the
upstream CLI source code.

## 1. Create a Codespace

1. Open this repository on GitHub.
2. Select **Code → Codespaces → Create codespace on main**.
3. Wait for the container setup to finish. The setup script installs the
   official `gemini-api` CLI using Google's published installer.

## 2. Add your Gemini API key securely

1. Create or obtain a key from [Google AI Studio](https://aistudio.google.com/api-keys).
2. In GitHub, open **Settings → Secrets and variables → Codespaces**.
3. Select **New repository secret**.
4. Set the name to `GEMINI_API_KEY` and paste the key as its value.
5. Save the secret, then stop and recreate/rebuild the Codespace if it was
   already running when the secret was added.

**Never paste your API key into this repository, a source file, a commit,
a screenshot, or a chat message.** Do not create a committed `.env` file.

## 3. Verify the installation

In the Codespaces terminal:

```bash
gemini-api version
gemini-api --help
gemini-api whoami
```

Check that the environment variable is available without printing its value:

```bash
if [ -n "${GEMINI_API_KEY:-}" ]; then
  echo "GEMINI_API_KEY is configured"
else
  echo "GEMINI_API_KEY is missing; add it in Codespaces secrets"
fi
```

## 4. Make a safe first test

Preview a request without sending it to the API:

```bash
gemini-api generate "Hello from my Codespace" --dry-run
```

Then, when the key is configured, make a real API request:

```bash
gemini-api generate -m gemini-4-hydrogen "Hello from my Codespace"
```

The upstream CLI README documents `gemini-4-hydrogen` as its Free Tier example.
Model availability and account limits can change; consult the upstream CLI
help and Gemini API documentation if a model is unavailable.

## 5. Useful commands

```bash
gemini-api --help
gemini-api models
gemini-api generate "Write a short welcome message"
gemini-api image "A simple abstract blue technology illustration" --out ./output/
gemini-api tts "Welcome to the demo." --out ./welcome.wav
```

Some media-generation models or commands may require a paid API key or billing
to be enabled. Check the current upstream documentation before using them.

## Upstream project

- Source: https://github.com/google-gemini/gemini-api-cli
- API keys: https://aistudio.google.com/api-keys
- Gemini API docs: https://aistudio.google.com/docs
