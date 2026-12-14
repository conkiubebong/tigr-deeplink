# Windows

`import deeplink` calls `advapi32.dll` to write the registry and `kernel32.dll` to read the command line. It uses the `win32.text` import of `tigr-win32`.

## Registry keys

All keys are under `HKCU\Software\Classes`, so only the current user is affected. For the scheme `myapp`:

| Key | Value name | Data |
| --- | --- | --- |
| `myapp` | (Default) | `URL:myapp` |
| `myapp` | `URL Protocol` | empty string |
| `myapp\shell\open\command` | (Default) | `"C:\MyApp\myapp.exe" "%1"` |

- `deeplink_is_registered` is `True` when `myapp\shell\open\command` exists. It does not compare the command with your program path.
- `deeplink_unregister` deletes `command`, `open`, `shell` and `myapp`, in this order. Windows does not delete a key that still has subkeys, so keys that you or another program added stay, together with their parents.

## Reading the URI

`deeplink_from_args` reads the command line of the process, skips the program path and returns the first argument that contains `://`. Double quotes are removed from the argument.

An option such as `--server=https://example.com` also contains `://` and is returned if it comes first.

Windows puts the URI into `"%1"` as it is. A caller that does not percent-encode a `"` in the URI can end the quoting and add arguments to your command line. This module cannot prevent that, so do not let other command-line options of a registered program do anything dangerous.

## Do not use this import on Linux

A program that imports `deeplink` can be built for a Linux target, but the functions call Windows DLLs. The Linux import is described in [Linux](linux.md).

Back to [documentation index](../README.md).
