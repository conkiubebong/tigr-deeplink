# tigr-deeplink documentation

A deep link is a URI with your own scheme, such as `myapp://open/page`. After you register the scheme, the operating system starts your program and passes the URI to it.

- [Usage](usage.md): register, check, remove and receive deep links
- [Windows](platforms/windows.md): registry keys, argument parsing, limits
- [Linux](platforms/linux.md): current status of the `deeplink_linux` import

| Platform | Import | Status |
| --- | --- | --- |
| Windows x64 | `deeplink` | Works; covered by `tests/test_deeplink.tg` |
| Linux x64 | `deeplink_linux` | Does not compile with daomai 0.2.7 |
| Android ARM64 | none | Not supported |

The URI scheme registration pattern comes from [tauri-plugin-deep-link](https://github.com/tauri-apps/tauri-plugin-deep-link) (MIT / Apache-2.0).
