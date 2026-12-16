#!/usr/bin/env bash
# Valida e cria um commit local contendo exatamente um post.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ "$#" -ne 1 ]; then
  echo "Uso: $0 _posts/AAAA-MM-DD-slug.md" >&2
  exit 2
fi
post="$1"
if [[ ! "$post" =~ ^_posts/[0-9]{4}-[0-9]{2}-[0-9]{2}-[a-z0-9-]+\.md$ ]] || [ ! -f "$post" ]; then
  echo "Informe um post Markdown existente em _posts/." >&2
  exit 2
fi
if ! git diff --cached --quiet; then
  echo "Há mudanças já preparadas no índice. Revise-as antes de commitar." >&2
  exit 1
fi
if command -v docker >/dev/null 2>&1; then
  ./scripts/check.sh
else
  bundle exec jekyll build
fi
git add -- "$post"
git commit -m "docs(blog): registra post ${post##*/}"
