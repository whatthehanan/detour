# Using Detour

- [Record traffic](#record-traffic)
- [Read HTTPS requests](#read-https-requests)
- [Find and inspect requests](#find-and-inspect-requests)
- [Repeat a request](#repeat-a-request)
- [Map Local](#map-local)
- [Map Remote](#map-remote)
- [How rules match](#how-rules-match)
- [Phones and other devices](#phones-and-other-devices)
- [Use it from the terminal](#use-it-from-the-terminal)
- [Keyboard shortcuts](#keyboard-shortcuts)
- [When something doesn't work](#when-something-doesnt-work)
- [Uninstall](#uninstall)

## Record traffic

![Detour before the first request, with two steps to get started](images/start.png)

**The whole Mac.** Press **Turn on system proxy**, or use the **System proxy** switch at the top. macOS may ask for your password. Detour saves your current proxy settings first. They come back when you switch it off or quit.

**One app or command.** Leave the system proxy off and set the app's HTTP proxy to `127.0.0.1`, port `9090`. For example:

```bash
curl -x http://127.0.0.1:9090 http://example.com/
```

**Pause** stops recording while traffic keeps flowing. **Clear** empties the list.

If your Mac already uses a proxy, for example at work, requests skip that proxy while Detour's system proxy is on.

## Read HTTPS requests

Encrypted requests show only their host until you set up decryption:

1. Open the **HTTPS** page, or press **Set up HTTPS**.
2. Press **Trust certificate** and enter your Mac password.
3. Switch on **Decrypt HTTPS**. If that switch is what brought you to this page, it goes on by itself.

![The HTTPS page, with the certificate and the decryption switch](images/https.png)

Detour then answers in the site's place with a certificate it makes for that site, and opens its own encrypted connection to the real site. The certificate that signs these was made on your Mac.

- **Never decrypt these hosts** takes host names separated by commas. `*.example.com` also covers `example.com`. Use it for banking, and for apps that stop working while decryption is on.
- **Firefox** keeps its own list of certificates. Press **Show in Finder** and import `ca.pem` in Firefox's settings.
- When you no longer need decryption, switch it off and press **Stop trusting**.

## Find and inspect requests

Type in the filter field to search addresses, methods and status codes. The buttons beside it show only failed or mapped requests, or hide encrypted ones. A request counts as failed when there was no reply or the status is 400 or higher.

Click a request to open it. Switch between **Response** and **Request**, and drag the line above the details to change their height. JSON is laid out, compressed bodies are unpacked, and binary data is shown as hex.

**Copy** puts the address, a `curl` command or the body on the clipboard. The `curl` command includes cookies and other secrets from the request, so check it before you share it.

## Repeat a request

Open a request and press **Repeat**, or press ⌘R. It is sent again with the same headers and body, and the new one appears at the end of the list. Rules apply to it too, so this is a quick way to test one.

Requests with a body over 4 MB can't be repeated, because Detour doesn't keep all of it.

## Map Local

Answers a request with a file or folder on your Mac.

| When a request goes to | Answer with | Result |
|---|---|---|
| `example.com/app.js` | `~/work/app.js` | That file |
| `example.com/static/*` | `~/work/static` | `example.com/static/css/a.css` gets `~/work/static/css/a.css` |

If the file doesn't exist, the request goes to the real server. A request can never reach files outside the folder you chose.

## Map Remote

Sends a request to another address.

| When a request goes to | Send it to | Result |
|---|---|---|
| `api.example.com` | `localhost:3000` | The whole site goes to your server |
| `api.example.com/v1/*` | `localhost:3000/v2/*` | `/v1/users?page=2` becomes `/v2/users?page=2` |

Without `http://` or `https://` in front, the new address keeps the scheme of the request. If your local server has no HTTPS, write `http://localhost:3000`.

## How rules match

![The Rules page with a finished rule and one that still needs an address](images/rules.png)

Add rules on the **Rules** page, or open a request and press **Map Local** or **Map Remote** to start from it.

- `*` stands for any text. Each `*` in the new address is filled with what the matching one stood for.
- An address without a path means the whole site.
- Without a scheme, a rule matches both HTTP and HTTPS.
- The query, the part after `?`, is ignored unless the rule has a `?` itself. Map Remote passes it along.
- When several rules match, the upper one wins. Use the arrow to move a rule up.
- Rules can only change HTTPS requests while **Decrypt HTTPS** is on.

An amber switch means a rule is on but unfinished. The text beside it says what is missing.

## Phones and other devices

By default only your own Mac can use Detour. To let devices on your network in, quit Detour and start it from the terminal:

```bash
/Applications/Detour.app/Contents/MacOS/detour --lan
```

1. In the device's Wi-Fi settings, set the HTTP proxy to your Mac's IP address and port `9090`.
2. On the device, open `http://proxy.setup` and install the certificate. On an iPhone, also switch it on under Settings → General → About → Certificate Trust Settings.
3. Switch on **Decrypt HTTPS** in Detour.

While `--lan` is on, anyone on that network can send traffic through your Mac. Only use it on networks you trust. Remove the proxy and the certificate from the device when you are done.

## Use it from the terminal

With Homebrew, the command is `detour`. Otherwise it is `/Applications/Detour.app/Contents/MacOS/detour`.

| Command or option | What it does |
|---|---|
| `detour` | Opens the window |
| `detour --headless` | Runs without a window and prints each request |
| `detour --restore` | Puts the Mac's proxy settings back after a crash |
| `--port N` | Listens on another port. The default is 9090 |
| `--system` | Turns on the system proxy from the start |
| `--lan` | Lets other devices on the network in |
| `--decrypt`, `--no-decrypt` | Decrypts HTTPS, or doesn't, for this run |

Press Ctrl-C to stop it. That also puts your proxy settings back.

## Keyboard shortcuts

| Keys | Action |
|---|---|
| ⌘1, ⌘2, ⌘3 | Traffic, Rules, HTTPS |
| ⌘F | Filter requests |
| ↑ and ↓ | Previous and next request |
| Page Up and Page Down | Scroll the list |
| Escape | Close the details |
| ⌘R | Repeat the open request |
| ⌘K | Clear the list |
| ⌘Q | Quit, and put the proxy settings back |

## When something doesn't work

**My browser says I'm offline or can't reach the proxy.** Detour probably stopped without putting your settings back. Open it again, or run `detour --restore`. You can also switch the proxy off by hand under System Settings → Network → your network → Details → Proxies.

**An app stops working while decryption is on.** It only accepts its own certificate. Add its host to **Never decrypt these hosts**.

**A site stays "Encrypted, not read".** Either decryption is off, the host is on the list above, or the site or app doesn't support TLS 1.3 and HTTP/1.1.

**An app doesn't show up.** It ignores the Mac's proxy settings, or uses HTTP/3.

**Detour closes right after it opens.** Another program probably uses port 9090. Start Detour from the terminal with `--port 9091`.

## Uninstall

1. On the **HTTPS** page, press **Stop trusting**, then quit Detour.
2. Run `brew uninstall --cask --zap detour`, or delete `Detour.app` and the folder `~/.detour`.
3. In Keychain Access, delete **Detour CA** if it is still there.
