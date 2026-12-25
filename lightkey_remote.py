#!/usr/bin/env python3
# Lightkey Remote. Copyright (c) the author. All rights reserved; see LICENSE.
# This file starts the compiled program in the folder "compiled". Run it as before:
#   python3 lightkey_remote.py            (or open the Lightkey Remote app)
import importlib.util
import marshal
import os
import sys

_file = os.path.join(os.path.dirname(os.path.abspath(__file__)), "compiled",
                     "lightkey_remote.cpython-%d%d.bin" % sys.version_info[:2])
try:
    with open(_file, "rb") as _f:
        _head, _body = _f.read(16), _f.read()
except OSError:
    _head = _body = b""
if _head[:4] != importlib.util.MAGIC_NUMBER:
    _text = ("This copy of Lightkey Remote was not built for Python %d.%d, which this Mac now has. "
             "Install the newest Lightkey Remote to put it right." % sys.version_info[:2])
    print(_text, file=sys.stderr)
    if sys.platform == "darwin" and len(sys.argv) > 1 and sys.argv[1] == "launch":
        import subprocess
        subprocess.run(["/usr/bin/osascript", "-e", "on run argv", "-e",
                        'display dialog (item 1 of argv) with title "Lightkey Remote" buttons {"OK"} default button 1',
                        "-e", "end run", _text], capture_output=True)
    sys.exit(1)
_main, _parts = marshal.loads(_body)


class _Loader:
    # Hands out the modules of the program, which are all in the file read above.
    @staticmethod
    def find_spec(name, path=None, target=None):
        if name in _parts:
            return importlib.util.spec_from_loader(name, _Loader, is_package=name == "lkremote")

    @staticmethod
    def create_module(spec):
        return None

    @staticmethod
    def exec_module(module):
        module.__file__ = os.path.join(os.path.dirname(os.path.abspath(__file__)), *module.__name__.split(".")) + ".py"
        exec(_parts[module.__name__], module.__dict__)


sys.meta_path.insert(0, _Loader)
exec(_main, globals())
