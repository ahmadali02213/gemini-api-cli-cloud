#!/usr/bin/env bash
set -euo pipefail

echo "Installing the official Gemini API CLI..."
curl -fsSL https://raw.githubusercontent.com/google-gemini/gemini-api-cli/main/scripts/install.sh | bash

echo
echo "Installation step finished."
if command -v gemini-api >/dev/null 2>&1; then
  gemini-api version
else
  echo "gemini-api was installed but is not yet on PATH in this shell."
  echo 'Try: source ~/.bashrc && gemini-api version'
fi
