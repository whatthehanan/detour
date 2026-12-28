# Security

## Report a vulnerability

Please don't open a public issue. Use [Report a vulnerability](https://github.com/whatthehanan/detour/security/advisories/new) on GitHub, which only the maintainer can see. Include the version, the steps to reproduce it, and what an attacker could do. Leave out real passwords and traffic.

Fixes go into the next release. Older versions aren't patched.

## What to expect from Detour

- **The certificate's private key** is in `~/.detour/ca.key`, readable only by your user. Anyone who has it can read or change your HTTPS traffic while the certificate is trusted. Never share it, and press **Stop trusting** when you no longer need decryption.
- **The TLS code** comes from Blood, whose authors call it unaudited and not ready for production. While decryption is on, it protects the connection between Detour and the site.
- **Sites with an invalid certificate** aren't decrypted. The app or browser sees the site's own certificate and decides for itself.
- **Recorded requests** stay in memory and are never written to disk, unless you save a body. They can hold passwords and cookies, and so can a copied `curl` command.
- **`--lan`** lets anyone on the network send traffic through your Mac, with no password. Without it, Detour only accepts connections from your own Mac.
- **The app isn't notarized** or signed with a developer certificate.
