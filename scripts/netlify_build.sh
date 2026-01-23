#!/usr/bin/env bash
set -euo pipefail

echo "🚀 Starting Flutter installation for Netlify..."

# Clone Flutter stable into HOME
if [ ! -d "$HOME/flutter" ]; then
  echo "📦 Cloning Flutter SDK..."
  git clone -b stable https://github.com/flutter/flutter.git --depth 1 "$HOME/flutter"
else
  echo "✅ Flutter already exists, skipping clone..."
fi

# Add flutter to PATH for this build
export PATH="$HOME/flutter/bin:$PATH"

# Show Flutter version
echo "📋 Flutter version:"
flutter --version

# Precache web artifacts
echo "🌐 Precaching web artifacts..."
flutter precache --web

# Build the web app
echo "🔨 Building web app..."
flutter build web --release

echo "✅ Build completed successfully!"
