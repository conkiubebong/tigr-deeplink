# Usage

The examples on this page are for Windows. For Linux, read [Linux](platforms/linux.md) first.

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

The module does not check the scheme name. Pass a fixed name that you choose, never text from a user or a file.

See also: [Windows details](platforms/windows.md).
