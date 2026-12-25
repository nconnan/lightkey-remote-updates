#!/bin/bash
# Installs Lightkey Remote on the Mac that runs Lightkey:
#   1. downloads the newest version from GitHub
#   2. puts "Lightkey Remote" in Applications, with its icon
#   3. opens it, which shows the address to type into the iPad
# Run it again at any time to repair or update the installation.
#
# Everything is inside one function that is called on the last line, so a download
# that was cut short runs nothing at all.
set -euo pipefail

REPO="nconnan/lightkey-remote-updates"

install_lightkey_remote() {
  if [ "$REPO" = "OWNER""/REPO" ]; then
    echo "This copy of the installer does not say where to download from." >&2
    echo "Use \"Install Lightkey Remote.command\" from the downloaded folder instead." >&2
    return 1
  fi
  if [ "$(uname)" != "Darwin" ]; then
    echo "Lightkey Remote installs on a Mac (the one that runs Lightkey)." >&2
    return 1
  fi
  if ! /usr/bin/python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)' >/dev/null 2>&1; then
    echo "Lightkey Remote needs Apple's command line tools, which include Python."
    echo "A window offering to install them should have opened. If not, run:  xcode-select --install"
    echo "When that has finished, run this installer again."
    return 1
  fi

  local work main
  work="$(/usr/bin/mktemp -d)"
  trap 'rm -rf "$work"' EXIT

  echo "Downloading Lightkey Remote..."
  /usr/bin/curl -fsSL --proto '=https' --tlsv1.2 --max-time 120 \
    "https://codeload.github.com/$REPO/zip/refs/heads/main" -o "$work/src.zip"
  /usr/bin/unzip -q "$work/src.zip" -d "$work/src"
  main="$(/usr/bin/find "$work/src" -maxdepth 2 -name lightkey_remote.py -print -quit)"
  if [ -z "$main" ]; then
    echo "The download is incomplete. Check the internet connection and try again." >&2
    return 1
  fi

  /usr/bin/python3 "$main" install-app "$@"
}

install_lightkey_remote "$@"
