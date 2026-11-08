#!/usr/bin/env bash
# Push PKGBUILD, .SRCINFO and the install script to the AUR.
# Usage: publish-aur.sh <commit-message>   (needs AUR_USERNAME, AUR_EMAIL and an AUR SSH key)
set -euo pipefail

commit_message=${1:?usage: publish-aur.sh <commit-message>}
files=(PKGBUILD .SRCINFO splashtop-business.install)

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

git clone ssh://aur@aur.archlinux.org/splashtop-business.git "$tmpdir"
install -m644 "${files[@]}" "$tmpdir/"

git -C "$tmpdir" config user.name "$AUR_USERNAME"
git -C "$tmpdir" config user.email "$AUR_EMAIL"
git -C "$tmpdir" add "${files[@]}"

if git -C "$tmpdir" diff --cached --quiet; then
  echo "AUR already matches; nothing to publish."
  exit 0
fi

git -C "$tmpdir" commit -m "$commit_message"
git -C "$tmpdir" push origin HEAD:master
