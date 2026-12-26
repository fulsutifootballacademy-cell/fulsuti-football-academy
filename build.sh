#!/usr/bin/env bash
set -euo pipefail
: "${SUPABASE_URL:?SUPABASE_URL is not set}"
: "${SUPABASE_PUBLISHABLE_KEY:?SUPABASE_PUBLISHABLE_KEY is not set}"
[[ $SUPABASE_PUBLISHABLE_KEY =~ ^sb_publishable_[A-Za-z0-9_-]+$ ]] || { echo "Refusing: only an sb_publishable_ key may reach the browser" >&2; exit 1; }
[[ $SUPABASE_URL =~ ^https://[a-z0-9]+\.supabase\.co$ ]] || { echo "Bad SUPABASE_URL" >&2; exit 1; }
mkdir -p dist
cp index.html public.html verify.html dist/
printf 'window.ENV={url:"%s",key:"%s"};\n' "$SUPABASE_URL" "$SUPABASE_PUBLISHABLE_KEY" > dist/config.js
echo "Built dist/"
