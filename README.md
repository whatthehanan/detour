<img src="assets/icon.svg" alt="" width="96">

# Detour

A debugging proxy for the Mac. See the HTTP and HTTPS requests your apps make, answer them from a local file, send them to another server, or repeat them.

Detour is written in [Blood](https://blood-lang.org) and draws its own native window, with no Electron or web view.

![Detour's list of requests, with the reply to one of them open below](docs/images/traffic.png)

[Website](https://detour-proxy.pages.dev/) · [Install](#install) · [Quick start](#quick-start) · [Features](#features) · [User guide](docs/guide.md) · [Limits](#limits) · [Contributing](CONTRIBUTING.md)

> [!WARNING]
> Detour is young, and Blood's TLS library is unaudited. Use HTTPS decryption for debugging only, and switch it off when you are done. [SECURITY.md](SECURITY.md) says what to expect.

## Install

You need macOS 15 or later on Apple silicon.

With [Homebrew](https://brew.sh):

```bash
brew install --cask whatthehanan/tap/detour
```

Or download the zip from the [latest release](https://github.com/whatthehanan/detour/releases/latest), unzip it and move `Detour.app` to your Applications folder.

Either way, macOS blocks Detour the first time you open it, because the app isn't notarized by Apple. Go to System Settings → Privacy & Security and choose **Open Anyway**.

You can also [build it yourself](#build-from-source).

## Quick start

1. Open Detour and press **Turn on system proxy**. macOS may ask for your password.
2. Open a page in your browser. Its requests appear in the list.
3. To read HTTPS requests too, press **Set up HTTPS**, then **Trust certificate**, and enter your Mac password.
4. Click a request to see its headers and body.

Quit Detour or switch **System proxy** off when you are done. Your own proxy settings come back.

## Features

- **System-wide.** One switch sends the web traffic of the whole Mac through Detour. You can also point a single app or command at it.
- **HTTPS.** Read encrypted requests with a certificate that is made on your Mac and never leaves it. Sites that can't be decrypted keep working and are shown as unread.
- **Map Local.** Answer a request with a file or folder on your Mac, such as a changed script or a made-up reply.
- **Map Remote.** Send a request to another address, such as your own development server.
- **Repeat.** Send a recorded request again.
- **Filters.** Search by address, method or status, or show only failed or mapped requests.
- **Readable bodies.** JSON is laid out, compressed bodies are unpacked, and binary data is shown as hex.
- **Copy and save.** Copy a request's address, its body or a `curl` command, or save the body to a file.
- **Safe to quit.** Detour saves your proxy settings before it changes them and puts them back when you quit. After a crash, opening it again does the same.
- **Other devices.** Look at the traffic of a phone or tablet on the same network.
- **Terminal.** Run it without a window and print each request.

![Two rules: one sends requests to a local server, and one still needs an address](docs/images/rules.png)

The [user guide](docs/guide.md) explains each of these.

## Limits

- Only sites that speak TLS 1.3 can be decrypted, because that is all Blood's TLS library supports. Other sites pass through unread.
- Requests travel as HTTP/1.1. Apps that only speak HTTP/2, such as gRPC clients, pass through unread. HTTP/3 doesn't use the proxy at all.
- Apps that ignore the Mac's proxy settings don't show up.
- Apps that only accept their own certificate stop working while decryption is on. Add their hosts to **Never decrypt these hosts**.
- Detour keeps the first 4 MB of each body and the last 5,000 requests, until you quit.

## Build from source

You need the Xcode Command Line Tools (`xcode-select --install`) and Blood 0.0.25. To install Blood:

```bash
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
```

```bash
sh install.sh --version 0.0.25
```

Then build and open Detour:

```bash
git clone https://github.com/whatthehanan/detour.git
```

```bash
cd detour
```

```bash
scripts/make-app.sh
```

```bash
open build/Detour.app
```

## Your data

Detour keeps its settings, rules and certificate in `~/.detour`. Recorded requests stay in memory and are gone when you quit. Detour has no telemetry and doesn't check for updates.

## Contributing

Bug reports and pull requests are welcome. [CONTRIBUTING.md](CONTRIBUTING.md) explains the code and the tests, and [SECURITY.md](SECURITY.md) how to report a vulnerability.

## License

[MIT](LICENSE)
