# rodrigomcps/homebrew-tap

Homebrew tap for [`mac-tune`](https://github.com/rodrigomcps/mac-tune) — read-only macOS forensics for battery sleep drain (DarkWake storms, Power Nap, `tcpkeepalive`, cloud-sync overlaps) and "System Data" disk leaks.

## Install

```bash
brew install rodrigomcps/tap/mac-tune
```

## Usage

```bash
mac-tune battery   # read-only battery & sleep-drain forensics + reversible fixes
mac-tune audit     # read-only System Data & leak audit
mac-tune doctor    # environment & Full Disk Access check
```
