# Contributing to Detour

Bug reports, fixes and ideas are welcome. For anything large, open an issue first so we can agree on the approach.

For a security problem, follow [SECURITY.md](SECURITY.md) instead of opening an issue.

## Report a bug

Say what you did, what you expected and what happened, along with the Detour version and your macOS version. Remove passwords, cookies and real data first, from screenshots too.

## Set up

Follow [Build from source](README.md#build-from-source). To run `blood` directly, set these in your shell first. Without the second one, linking can fail when Xcode is older than the macOS SDK.

```bash
export PATH="$HOME/.blood/bin:$PATH"
```

```bash
export DEVELOPER_DIR=/Library/Developer/CommandLineTools
```

To keep your own rules and certificate out of the way while you work, use another folder and port:

```bash
DETOUR_HOME=/tmp/detour-dev build/detour --port 9191
```

## Test

```bash
blood test
```

To look at every page without opening a window, let the tests save pictures of them:

```bash
mkdir -p /tmp/shots && DETOUR_SHOTS=/tmp/shots blood test
```

## Find your way around

| File | What it does |
|---|---|
| `main.blood` | Command line, and the loop that runs the window |
| `src/engine.blood` | The proxy: one thread that serves every connection |
| `src/http1.blood`, `src/body.blood` | Reading HTTP/1.1, and showing bodies |
| `src/hello.blood`, `src/link.blood` | The start of a TLS connection, and plain and encrypted connections |
| `src/ca.blood`, `src/config.blood` | The certificate, and the files in `~/.detour` |
| `src/rules.blood` | Map Local and Map Remote |
| `src/mac.blood` | The Mac's proxy settings and certificate trust |
| `src/hub.blood` | What the proxy and the window share |
| `src/app.blood`, `src/window.blood` | The window's state, and how it is drawn |

After changing `assets/icon.svg`, run `scripts/make-icon.sh` to make `assets/detour.icns` again.
