#!/usr/bin/env bash
# Preview local do blog com Docker, sem instalar Ruby.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! command -v docker >/dev/null 2>&1; then
  echo "Docker não encontrado. Use 'bundle exec jekyll serve' ou instale o Docker." >&2
  exit 1
fi

IMAGE="${BLOG_DEV_IMAGE:-ea/blog-dev}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  docker build -t "$IMAGE" -f Dockerfile.dev .
fi

exec docker run --rm -it \
  --volume "$PWD":/srv/jekyll \
  -p 4000:4000 \
  "$IMAGE" \
  jekyll serve --watch --host 0.0.0.0 --baseurl /blog
