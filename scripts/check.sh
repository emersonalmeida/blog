#!/usr/bin/env bash
# Build + checagens básicas do site. Requer Docker.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker não encontrado. Rode 'bundle exec jekyll build' e inspecione _site/." >&2
  exit 1
fi

IMAGE="${BLOG_DEV_IMAGE:-ea/blog-dev}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  docker build -t "$IMAGE" -f Dockerfile.dev .
fi

# Garante que um _site/ criado por container não fique com dono root.
docker run --rm --volume "$PWD":/srv/jekyll "$IMAGE" \
  chown -R "$(id -u):$(id -g)" /srv/jekyll/_site 2>/dev/null || true
rm -rf _site

docker run --rm --volume "$PWD":/srv/jekyll "$IMAGE" jekyll build
docker run --rm --volume "$PWD":/srv/jekyll "$IMAGE" \
  chown -R "$(id -u):$(id -g)" /srv/jekyll/_site

fail=0

check_file() {
  if [ -f "_site/$1" ]; then
    echo "ok   _site/$1"
  else
    echo "FAIL _site/$1 ausente" >&2
    fail=1
  fi
}

check_file index.html
check_file feed.xml
check_file sitemap.xml
check_file 404.html
check_file robots.txt
check_file assets/main.css
check_file assets/img/favicon.svg
check_file categorias/index.html
check_file tags/index.html

if grep -q '{% for' _site/categorias/index.html 2>/dev/null; then
  echo "FAIL /categorias/ ainda renderiza Liquid cru" >&2
  fail=1
else
  echo "ok   /categorias/ sem Liquid cru"
fi

if grep -q '{% for' _site/tags/index.html 2>/dev/null; then
  echo "FAIL /tags/ ainda renderiza Liquid cru" >&2
  fail=1
else
  echo "ok   /tags/ sem Liquid cru"
fi

# Um único <h1> por post (o título vem do layout).
for f in _site/*/index.html; do
  case "$f" in
    _site/assets/*) continue ;;
  esac
  n=$( (grep -o '<h1' "$f" || true) | wc -l | tr -d ' ')
  if [ "$n" -gt 1 ]; then
    echo "FAIL $f tem $n <h1>" >&2
    fail=1
  fi
done

# Resolve links e imagens locais sem fazer requisições externas.
docker run --rm --volume "$PWD":/srv/jekyll "$IMAGE" \
  ruby scripts/check-links.rb || fail=1

if [ "$fail" -ne 0 ]; then
  echo "Validação falhou." >&2
  exit 1
fi

echo "Validação ok."
