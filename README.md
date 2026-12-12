# splashtop-business-aur

[![AUR](https://img.shields.io/aur/version/splashtop-business?style=flat-square&label=splashtop-business&logo=archlinux)](https://aur.archlinux.org/packages/splashtop-business)
[![workflow](https://img.shields.io/github/actions/workflow/status/AugusDogus/splashtop-business-aur/update.yml?branch=main&label=update&logo=github&style=flat-square)](https://github.com/AugusDogus/splashtop-business-aur/actions/workflows/update.yml)

PKGBUILD and auto-updater for the [Splashtop Business](https://www.splashtop.com/business) Linux client.

## Install

From the [AUR](https://aur.archlinux.org/packages/splashtop-business) with your favorite AUR helper:

```bash
yay -S splashtop-business
# or
paru -S splashtop-business
```

Or from the latest [release](https://github.com/AugusDogus/splashtop-business-aur/releases/latest):

```bash
tar xf splashtop-business-*.src.tar.gz
cd splashtop-business
makepkg -si
```

## What it does

|               |                                                                                       |
| ------------- | ------------------------------------------------------------------------------------- |
| **Tracks**    | Splashtop's [Linux download article](https://support-splashtopbusiness.splashtop.com/hc/en-us/articles/4404715685147) via the help-center API |
| **Updates**   | `pkgver`, `pkgrel`, checksums, and `.SRCINFO`                                         |
| **Checks**    | Clean build in an Arch container, `.deb` version matches, no unresolved libraries     |
| **Publishes** | A GitHub release with the source package; the AUR when `AUR_PUBLISH` is `true`        |
| **Schedule**  | Every 6 hours, on pushes to `main`, and on manual dispatch                            |

## Packaging notes

- The client links `libxdo.so.3`, but Arch's `xdotool` now ships `libxdo.so.4`. The package builds `libxdo.so.3` from upstream xdotool 3.20211022.1 and keeps it private under `/opt/splashtop-business/lib` (found via `RUNPATH`).
- The client loads `libavcodec.so`, `libavutil.so`, and `libswscale.so` at runtime, so `ffmpeg` is a dependency.

## AUR publishing

Set repository variable `AUR_PUBLISH=true` and secrets `AUR_SSH_PRIVATE_KEY`, `AUR_USERNAME`, and `AUR_EMAIL`.
