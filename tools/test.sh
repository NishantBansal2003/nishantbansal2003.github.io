#!/usr/bin/env bash
set -eu

case "${1:-}" in
  -h|--help) echo "Usage: bash tools/test.sh"; exit 0 ;;
  "") ;;
  *) echo "Unknown option: $1" >&2; exit 1 ;;
esac

JEKYLL_ENV=production bundle exec jekyll build
python3 tools/check-palette.py _site/assets/css/jekyll-theme-chirpy.css
bundle exec htmlproofer _site --disable-external \
  --ignore-urls "/^http:\/\/127.0.0.1/,/^http:\/\/0.0.0.0/,/^http:\/\/localhost/"
