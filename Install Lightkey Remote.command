#!/bin/bash
# Double-click to install Lightkey Remote from this folder: it goes into Applications
# with its icon, and opens to show the address for the iPad.
cd "$(dirname "$0")" || exit 1
if ! /usr/bin/python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)' >/dev/null 2>&1; then
  echo "Lightkey Remote needs Apple's command line tools, which include Python."
  echo "A window offering to install them should have opened. If not, run:  xcode-select --install"
  echo "When that has finished, double-click this file again."
  exit 1
fi
/usr/bin/python3 lightkey_remote.py install-app
echo
echo "You can close this window."
