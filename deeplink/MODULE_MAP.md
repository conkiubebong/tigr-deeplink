# Module map

## Capabilities

Distribution `tigr-deeplink` exposes two import names:

| Import | Platform | Description |
| --- | --- | --- |
| `deeplink` | Windows x64 | Full public API backed by advapi32.dll + kernel32.dll |
| `deeplink_linux` | Linux x64 | Same function names over libc popen/system + xdg-mime; does not compile with daomai 0.2.7 |

| Capability | Public API |
| --- | --- |
| Register URI scheme | `deeplink_register(scheme, exe_path) -> bool` |
| Unregister URI scheme | `deeplink_unregister(scheme)` |
| Check registration | `deeplink_is_registered(scheme) -> bool` |
| Read URI from argv | `deeplink_from_args() -> str` |

## Source ownership

| File | Platform | Responsibility |
| --- | --- | --- |
| `deeplink/__init__.tg` | Windows | Public API; re-exports from `deeplink_win.tg` |
| `deeplink/deeplink_win.tg` | Windows | advapi32.dll registry ops, kernel32.dll GetCommandLineW |
| `deeplink_linux/__init__.tg` | Linux | libc popen/system, xdg-mime, .desktop file I/O |

## Dependencies

| Import | Used in | Version |
| --- | --- | --- |
| `win32.text` | `deeplink/deeplink_win.tg` | tigr-win32 v0.1.0 |

The Linux backend (`deeplink_linux/__init__.tg`) uses `libc.so.6` directly with no other module dependencies.
