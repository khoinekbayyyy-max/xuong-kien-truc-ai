#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [[ "$(uname -s)" != Darwin ]]; then echo "Bản này dành cho macOS."; exit 1; fi
if ! command -v node >/dev/null || ! command -v npm >/dev/null; then echo "Cần Node.js 22.12+ từ https://nodejs.org/"; exit 1; fi
node -e 'const [a,b]=process.versions.node.split(".").map(Number);if(a<22||(a===22&&b<12)){console.error("Cần Node.js 22.12+");process.exit(1)}'
if ! xcode-select -p >/dev/null 2>&1; then echo "Cần Xcode Command Line Tools: xcode-select --install"; exit 1; fi
CACHE="$HOME/Library/Application Support/Xuong Kien Truc AI/devkit-0a36fef"
if [[ ! -d "$CACHE/.git" ]]; then
  mkdir -p "$(dirname "$CACHE")"
  git clone https://github.com/openai/sign-in-with-chatgpt-devkit.git "$CACHE"
fi
git -C "$CACHE" checkout --detach 0a36fefeb913055c8c7a1a29b63d82b96b2e841a
if [[ ! -f "$CACHE/packages/local/dist/index.js" || ! -x "$CACHE/node_modules/.bin/electron" ]]; then
  (cd "$CACHE" && npm ci && npm run build -w @siwc/local)
fi
export STUDIO_DEVKIT_DIR="$CACHE"
exec "$CACHE/node_modules/.bin/electron" "$PWD/main.mjs"