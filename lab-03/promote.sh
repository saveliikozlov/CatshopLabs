#!/usr/bin/env bash
set -euo pipefail

ref=${1:?expected image@sha256:digest}
commit=${2:?expected commit SHA}
[[ "$ref" =~ ^[^@]+@sha256:[0-9a-f]{64}$ && "$commit" =~ ^[0-9a-f]{40}$ ]] || {
  echo "Expected an image pinned by digest and a full commit SHA" >&2
  exit 1
}

tag="${ref%@*}:$commit"
docker buildx imagetools create --prefer-index=false --tag "$tag" "$ref"
digest=$(docker buildx imagetools inspect "$tag" --format '{{.Manifest.Digest}}')
if [[ "$digest" != "${ref#*@}" ]]; then
  echo "The tag $tag resolved to $digest instead of ${ref#*@}" >&2
  exit 1
fi
printf '%s\n' "$ref" > "$(dirname "$0")/published.txt"
