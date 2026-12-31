#!/usr/bin/env bash
set -eu

host=127.0.0.1
while (($#)); do
  case "$1" in
    -H|--host) host="${2:?Missing host}"; shift 2 ;;
    -p|--production) export JEKYLL_ENV=production; shift ;;
    -h|--help)
      echo "Usage: bash tools/run.sh [-H|--host HOST] [-p|--production]"
      exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

exec bundle exec jekyll serve --livereload --host "$host"
