# Lightkey Remote – releases

Releases of **Lightkey Remote**: view and switch [Lightkey](https://lightkeyapp.com) cues from an
iPad, an iPhone or another Mac on the same network. The program's source code is private; this
repository only holds the built program.

![The remote on an iPad](screenshot-ipad.png)

## Install (on the Mac that runs Lightkey)

Open Terminal, paste this line and press Return:

    curl -fsSL https://raw.githubusercontent.com/nconnan/lightkey-remote-updates/main/install.sh | bash

It puts **Lightkey Remote** in Applications and opens it. The page that opens shows the address and
a code to scan with the iPad, and a short checklist of what is left to set up.

## Updates

A Mac that runs Lightkey Remote updates itself from here. A newer version is downloaded in the
background and used the next time the app is opened, never while it is running.

Every release is signed by the owner. An installed copy checks the signature before it takes an
update, and ignores anything that is not signed or was changed afterwards.

## Licence

Copyright © 2026 Nicholas J. F. Connan. All rights reserved. See [LICENSE](LICENSE). Lightkey Remote
is an independent program, not made or endorsed by the makers of Lightkey.
