# tigr-deeplink

Register URI schemes and receive deep links in Tigr programs.

## Install

```sh
daomai install tigr-deeplink
```

## Import

```python
import deeplink
```

## API

```python
deeplink.deeplink_register(scheme: str, exe_path: str) -> bool
deeplink.deeplink_unregister(scheme: str)
deeplink.deeplink_is_registered(scheme: str) -> bool
deeplink.deeplink_from_args() -> str
```

## Example

```python
import deeplink
import platform

exe = "C:\\MyApp\\myapp.exe" if platform.name() == "windows" else "/usr/local/bin/myapp"

# Register "myapp://" so the OS opens myapp.exe for myapp:// URLs
deeplink.deeplink_register("myapp", exe)

# At program startup, check if launched via deep link
uri = deeplink.deeplink_from_args()
if uri != "":
    print("launched via deep link: " + uri)

# Check registration
if deeplink.deeplink_is_registered("myapp"):
    print("myapp:// is registered")

# Remove registration
deeplink.deeplink_unregister("myapp")
```

## Platform support

| Platform | Backend |
| --- | --- |
| Windows x64 | `HKCU\Software\Classes` via `advapi32.dll` |
| Linux x64 | `~/.local/share/applications` `.desktop` file + `xdg-mime` |

On Linux, `xdg-mime` and `update-desktop-database` must be installed; the functions silently no-op when they are absent.

## Origin

Ported from the URI scheme registration pattern used by
[tauri-plugin-deep-link](https://github.com/tauri-apps/tauri-plugin-deep-link)
(MIT / Apache-2.0).  No upstream code was copied; only the registry key layout
and `.desktop` approach were taken as reference.
