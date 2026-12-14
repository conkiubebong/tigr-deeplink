#!/bin/sh
# Run the built Linux test binary: sh tests/run_tests_linux.sh <binary>
# Uses a throwaway HOME and a stand-in xdg-mime; nothing of the user's is touched.
bin=$(readlink -f "$1") || exit 1
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
fail=0

cp "$bin" "$tmp/test_bin" && chmod +x "$tmp/test_bin" || exit 1
mkdir -p "$tmp/shim" "$tmp/state" "$tmp/cwd"
cat > "$tmp/shim/xdg-mime" <<'EOF'
#!/bin/sh
case "$1" in
default) echo "$2" > "$DL_STATE/${3#x-scheme-handler/}" ;;
query)
    f="$DL_STATE/${3#x-scheme-handler/}"
    [ -f "$f" ] && [ -f "$HOME/.local/share/applications/$(cat "$f")" ] && cat "$f" ;;
esac
exit 0
EOF
chmod +x "$tmp/shim/xdg-mime"

export DL_STATE="$tmp/state"
export HOME="$tmp/ho me'\$(touch PWN_home)"
export PATH="$tmp/shim:$PATH"
# A handler at a path that needs Exec quoting; it records the arguments it gets.
export RECORDER="$tmp/re c'\$x\"y\`z;&/handler"
mkdir -p "$HOME" "$(dirname "$RECORDER")"
printf '#!/bin/sh\nprintf "%%s\\n" "$#" "$@" > "$DL_STATE/launched"\n' > "$RECORDER"
chmod +x "$RECORDER"

cd "$tmp/cwd" || exit 1
"$tmp/test_bin" || fail=1

uri='tigrlaunch://open/a b?q=$(touch PWN_uri)&x="1"'
desktop="$HOME/.local/share/applications/tigrlaunch-uri-handler.desktop"
# Launch the .desktop file as a desktop environment does, through GLib.
python3 -I - "$desktop" "$uri" <<'EOF' || fail=1
import ctypes, sys
gio = ctypes.CDLL("libgio-2.0.so.0")
new = gio.g_desktop_app_info_new_from_filename
new.restype = ctypes.c_void_p
new.argtypes = [ctypes.c_char_p]
app = new(sys.argv[1].encode())
if not app:
    sys.exit("FAIL: GLib rejects the .desktop file")
class GList(ctypes.Structure):
    _fields_ = [("data", ctypes.c_char_p), ("next", ctypes.c_void_p), ("prev", ctypes.c_void_p)]
uris = GList(sys.argv[2].encode(), None, None)
launch = gio.g_app_info_launch_uris
launch.argtypes = [ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_void_p]
if not launch(app, ctypes.byref(uris), None, None):
    sys.exit("FAIL: GLib could not launch the handler")
EOF
n=0
while [ ! -s "$DL_STATE/launched" ] && [ $n -lt 50 ]; do sleep 0.1; n=$((n + 1)); done
if [ "$(cat "$DL_STATE/launched" 2>/dev/null)" != "$(printf '1\n%s' "$uri")" ]; then
    echo "FAIL: handler did not receive exactly the URI"; fail=1
fi

# deeplink_from_args: URI as the only argument (what the .desktop file does) and later.
EXPECT_URI="$uri" "$tmp/test_bin" "$uri" || fail=1
EXPECT_URI="$uri" "$tmp/test_bin" --flag "$uri" || fail=1

pwned=$(find "$tmp" -name 'PWN*')
if [ -n "$pwned" ]; then
    echo "FAIL: shell injection, files created:"; echo "$pwned"; fail=1
fi
[ $fail -eq 0 ] && echo "LINUX OK"
exit $fail
