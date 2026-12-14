# Linux

**The `deeplink_linux` import does not work at present.** A program that imports it does not build with daomai 0.2.7:

```text
deeplink_linux/__init__.tg:33: malformed `@extern`: expected C with dll= and/or name=, or indirect=True
```

The source declares its `libc.so.6` functions with `lib=`, and the compiler accepts `dll=` only.

A second problem is in `deeplink_from_args`: it starts at the second entry of `sys.argv`, but with daomai 0.2.7 the first entry is already the first argument. A URI passed as the only argument, which is what the generated `.desktop` file does, is not returned.

## Intended behavior

The import has the same four function names as [`deeplink`](../usage.md#api). This is what the source is written to do:

- `deeplink_register` writes `~/.local/share/applications/<scheme>-uri-handler.desktop`, then runs `xdg-mime default` and `update-desktop-database`. It returns `True` when the file was written, even if these two commands are missing.
- `deeplink_is_registered` is `True` when `xdg-mime query default x-scheme-handler/<scheme>` names that file.
- `deeplink_unregister` deletes the file and runs `update-desktop-database`.

The values are placed into shell commands and the `.desktop` file without escaping. A scheme or path with quotes, spaces or shell characters can break registration or run other commands.

Back to [documentation index](../README.md).
