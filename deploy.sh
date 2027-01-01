#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"
if [[ ! -f index.html || -L index.html ]]; then
  echo "index.html must be a regular file, not a symlink." >&2
  exit 1
fi

work="$(mktemp -d /tmp/pookiebco-deploy.XXXXXX)"
trap 'rm -rf "$work"' EXIT
upload="$work/public"
mkdir "$upload"
cp index.html "$upload/index.html"
echo "Files to upload:"
find "$upload" -mindepth 1 -print
read -r -p "Deploy these files to pookiebco production? [y/N] " answer
[[ "$answer" == y || "$answer" == Y ]] || { echo "Canceled."; exit 1; }

unset CLOUDFLARE_API_TOKEN CLOUDFLARE_API_KEY CLOUDFLARE_EMAIL CLOUDFLARE_ACCOUNT_ID
(cd "$work" && npx wrangler pages deploy "$upload" --project-name=pookiebco --branch=main)
