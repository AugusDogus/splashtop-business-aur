#!/usr/bin/env bash
# Test-build the package and check it before anything is published. Run as a non-root user
# with depends and makedepends already installed. Also produces the source package.
set -euo pipefail

cd "${1:-.}"
pkgver=$(sed -nE 's/^pkgver=//p' PKGBUILD)

makepkg -f --cleanbuild --noconfirm

debver=$(bsdtar -xOf src/control.tar.* ./control | sed -nE 's/^Version: //p')
if [[ $debver != "$pkgver" ]]; then
  echo "error: the .deb reports Version '$debver' but pkgver is $pkgver. Nothing was published." >&2
  exit 1
fi

missing=$(ldd pkg/splashtop-business/opt/splashtop-business/splashtop-business | grep 'not found' || true)
if [[ -n $missing ]]; then
  echo "error: splashtop-business $pkgver needs libraries the package does not provide. Fix depends or bundle them; nothing was published." >&2
  echo "$missing" >&2
  exit 1
fi

makepkg --source -f
