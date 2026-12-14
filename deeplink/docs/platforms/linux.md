# Linux

```tigr
from deeplink_linux import deeplink_register, deeplink_from_args

uri: str = deeplink_from_args()
if uri != "":
    print("launched via: " + uri)
elif deeplink_register("myapp", "/opt/myapp/myapp"):
    print("registered myapp://")
```

The import has the same four function names as [`deeplink`](../usage.md#api).

- `deeplink_register` writes `~/.local/share/applications/<scheme>-uri-handler.desktop`, then runs `xdg-mime default` and `update-desktop-database`. It returns `True` when the file was written, even if these two commands are missing.
- `deeplink_is_registered` is `True` when `xdg-mime query default x-scheme-handler/<scheme>` names that file.
- `deeplink_unregister` deletes the file and runs `update-desktop-database`.

## Arguments

- The scheme must be a letter followed by letters, digits, `+`, `-` or `.`.
- `exe_path` is one program path. Arguments cannot be added to it: `"/usr/bin/python3 /opt/app.py"` is read as a single file name with a space. Register a launcher script instead.
- A path that is empty or contains `=` or a control character (such as a line break) is refused.
- A path that contains `%` is written as the Desktop Entry specification says, but GLib-based desktops do not load such a file. Avoid `%` in the path.

A refused scheme or path makes `deeplink_register` return `False` and change nothing. `deeplink_unregister` and `deeplink_is_registered` do nothing and return `False` for a refused scheme.

## Releases up to v0.1.5

`deeplink_linux` in these releases does not build with daomai 0.2.7. Do not repair that by hand: the scheme and the path were put into shell commands without escaping, so they could run other commands, and `deeplink_from_args` missed a URI passed as the only argument.

## Tests

`tests/run_tests_linux.ps1` builds the tests on Windows and runs them under WSL. They cover Debian without a desktop session, so opening a link from a browser in a GNOME or KDE session is not tested.

Back to [documentation index](../README.md).
