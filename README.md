# tigr_deeplink

Register custom URI schemes (deep links) for the current user and read the URI your program was launched with.

Windows x64 is the verified target. The Linux backend is tested under WSL2 Debian; see [Linux](deeplink/docs/platforms/linux.md). Android is not supported.

Releases up to v0.1.5 do not check the scheme or the program path. The fix is on `main` and not yet released. With those releases, pass only fixed values that you choose.

## Install

```
daomai install tigr_deeplink
```

The dependency `tigr_win32` is listed in `update.json`.

## Quick start (Windows)

```tigr
import deeplink

uri: str = deeplink.deeplink_from_args()
if uri != "":
    print("launched via: " + uri)
elif deeplink.deeplink_register("myapp", "C:\\MyApp\\myapp.exe"):
    print("registered myapp://")
```

## Imports

| Import | Platform | Documentation |
| --- | --- | --- |
| `deeplink` | Windows x64 | [Usage](deeplink/docs/usage.md), [Windows details](deeplink/docs/platforms/windows.md) |
| `deeplink_linux` | Linux x64 | [Linux](deeplink/docs/platforms/linux.md) |

All documentation: [deeplink/docs](deeplink/docs/README.md).

## License

[MIT](deeplink/LICENSE-MIT) or [Apache-2.0](deeplink/LICENSE-APACHE).
