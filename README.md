# tigr-deeplink

Register custom URI schemes (deep links) and read the launch URI from the command line. Uses the Windows Registry (HKCU\Software\Classes) on Windows x64 and an XDG `.desktop` file with `xdg-mime` on Linux x64.

## Install

```
daomai install tigr-deeplink
```

## Quick start

```tigr
import deeplink
import platform

exe: str = "C:\\MyApp\\myapp.exe"
if platform.name() != "windows":
    exe = "/usr/local/bin/myapp"

deeplink.deeplink_register("myapp", exe)

# At startup, check if launched via a deep link
uri: str = deeplink.deeplink_from_args()
if uri != "":
    print("launched via: " + uri)
```

## API

### `deeplink_register(scheme: str, exe_path: str) -> bool`
Register `scheme://` so the OS launches `exe_path` with the URI as the first argument. Returns `True` on success.

### `deeplink_unregister(scheme: str) -> None`
Remove the URI scheme registration. No-op when the scheme is not registered.

### `deeplink_is_registered(scheme: str) -> bool`
Return `True` when `scheme://` is currently registered for the current user.

### `deeplink_from_args() -> str`
Return the deep link URI the process was launched with (the first command-line argument that contains `"://"`), or `""` when the process was not launched via a deep link. Call once at startup.

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ✅ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
