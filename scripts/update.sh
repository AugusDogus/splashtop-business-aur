#!/usr/bin/env bash
# Bump PKGBUILD and .SRCINFO to Splashtop's current Linux release. Run as a non-root user.
# Writes `changed` and `version` to $GITHUB_OUTPUT when set.
set -euo pipefail

cd "${1:-.}"
# Zendesk API for Splashtop's "Download Splashtop Business app for Linux" article.
article=https://support-splashtopbusiness.splashtop.com/api/v2/help_center/en-us/articles/4404715685147.json

url=$(curl -fsSL "$article" \
  | grep -oE 'https://download\.splashtop\.com/linuxclient/splashtop-business_Ubuntu_v[0-9.]+_amd64\.tar\.gz' \
  | sort -uV | tail -n1) || true
if [[ -z $url ]]; then
  echo "error: no Ubuntu download link found in $article. The article layout may have changed; PKGBUILD untouched." >&2
  exit 1
fi
latest=$(sed -E 's/.*_v([0-9.]+)_amd64.*/\1/' <<<"$url")
current=$(sed -nE 's/^pkgver=//p' PKGBUILD)

changed=false
if [[ $(vercmp "$latest" "$current") -gt 0 ]]; then
  echo "updating $current -> $latest"
  sed -i -E "s/^pkgver=.*/pkgver=$latest/; s/^pkgrel=.*/pkgrel=1/" PKGBUILD
  updpkgsums
  makepkg --printsrcinfo > .SRCINFO
  changed=true
else
  echo "up to date: $current (upstream $latest)"
fi

if [[ -n ${GITHUB_OUTPUT:-} ]]; then
  echo "changed=$changed" >> "$GITHUB_OUTPUT"
fi
