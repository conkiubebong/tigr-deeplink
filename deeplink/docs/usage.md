# Usage

The examples on this page are for Windows. For Linux, see [Linux](platforms/linux.md).

## Register a scheme

```tigr
import deeplink

if deeplink.deeplink_register("myapp", "C:\\MyApp\\myapp.exe"):
    print("registered")
else:
    print("registration failed")

print(str(deeplink.deeplink_is_registered("myapp")))

deeplink.deeplink_unregister("myapp")
print(str(deeplink.deeplink_is_registered("myapp")))
```

The program prints `registered`, `True` and `False`.

Pass the full path of the program to start. Registration replaces the command of a scheme that already exists for the current user.

## Receive a deep link

Call `deeplink_from_args` when your program starts.

```tigr
import deeplink

uri: str = deeplink.deeplink_from_args()
if uri == "":
    print("normal start")
else:
    print("launched via: " + uri)
```

Started as `myapp.exe myapp://open/page`, the program prints `launched via: myapp://open/page`.

Any program or web page can open a link with your scheme, so treat the URI as untrusted input.

## API

| Function | Result |
| --- | --- |
| `deeplink_register(scheme: str, exe_path: str) -> bool` | Makes `scheme://` start `exe_path` with the URI as the first argument. `True` on success. |
| `deeplink_unregister(scheme: str) -> None` | Removes the registration. Does nothing when the scheme is not registered. |
| `deeplink_is_registered(scheme: str) -> bool` | `True` when the scheme is registered for the current user. |
| `deeplink_from_args() -> str` | The first command-line argument that contains `"://"`, or `""`. |

The `deeplink` import also has the constant `VERSION`. Its value is `"0.1.0"` and does not follow the release number.

A scheme is a letter followed by letters, digits, `+`, `-` or `.`. Other names, including names with `_`, are refused: `deeplink_register` returns `False`, `deeplink_is_registered` returns `False` and `deeplink_unregister` does nothing.

`deeplink_register` also refuses an `exe_path` that is empty or contains a control character or, on Windows, a `"` or a `%` followed by a letter, a digit, `*` or `~`. For Linux paths, see [Linux](platforms/linux.md#arguments).

Releases up to v0.1.5 make none of these checks.

See also: [Windows details](platforms/windows.md).
