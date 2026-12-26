# Wireveil

A native, high-performance **macOS network monitor, System Extension firewall, and encrypted DNS proxy** built with Swift 6 and SwiftUI.

- **Universal2:** Apple Silicon (`arm64`) + Intel (`x86_64`), macOS 15.0 (Sequoia) or newer
- **Signed & Notarized:** Apple Developer ID–signed and notarized with Hardened Runtime
- **Automatic Updates:** Built-in **Sparkle 2** EdDSA-signed updates (*Wireveil → Check for Updates…*)
- **Zero Telemetry:** All rules, traffic history, and logs stay strictly on your Mac

---

## 1. Install

### Option A — Homebrew (Recommended, installs App + `wireveil` CLI)
```bash
brew install --cask fuatu/wireveil/wireveil
```

### Option B — Direct DMG Download
1. Download the latest notarized `Wireveil-<version>.dmg` from [Releases](https://github.com/fuatu/homebrew-wireveil/releases).
2. Open the `.dmg` and drag **Wireveil.app** into **`/Applications`** *(macOS requires apps with System Extensions to run from `/Applications`)*.
3. *(Optional)* Link the CLI onto your `PATH`:
   ```bash
   ln -sf /Applications/Wireveil.app/Contents/MacOS/wireveil /opt/homebrew/bin/wireveil
   ```

---

## 2. First-Time Setup: Enabling macOS System Extensions

Because Wireveil enforces firewall rules and encrypted DNS inside macOS's native Network Extension framework, macOS requires your explicit one-time approval before the extensions can run.

### Step 1 — Launch Wireveil from `/Applications`
Open **Wireveil** from `/Applications` (or run `open /Applications/Wireveil.app`).

### Step 2 — Request Activation
- **In the app:** Open **Settings (`⌘,`) → Advanced** and click **Install / Enable** for **Kernel Firewall (Filter Extension)** and (optionally) **Encrypted DNS Proxy (DNS Extension)** — *or*
- **Via CLI:**
  ```bash
  wireveil extensions activate-filter
  wireveil extensions activate-dns
  ```

### Step 3 — Approve in macOS System Settings
When macOS notifies you that system software from **Fuat Ulugay** was blocked from loading:
1. Open **System Settings → General → Login Items & Extensions**.
2. Scroll to **Network Extensions** and click the **`ⓘ`** button next to it.
3. Toggle **ON**:
   - **Wireveil Filter Extension** *(per-app firewall, blocklists & Emergency Lockdown)*
   - **Wireveil DNS Proxy Extension** *(optional system-wide encrypted DoH)*
4. Authenticate with **Touch ID** or your Mac password.

### Step 4 — Allow the Network Filter & DNS Proxy Prompts
macOS will display up to two standard confirmation dialogs:
1. **"Wireveil Would Like to Filter Network Content"** → click **Allow**.
2. **"Wireveil Would Like to Add DNS Proxy Configurations"** → click **Allow** *(if you enabled Encrypted DNS)*.

*(Optional via CLI to turn on Encrypted DNS right after approval:)*
```bash
wireveil dns enable
```

### Step 5 — Verify Everything Is Active
Run:
```bash
wireveil status
```
You should see both **Filter Extension** and **DNS Proxy** active with live flow and DoH counters, or check the green **`Kernel Live`** indicator in the top-left of the Wireveil window.

---

## 3. Useful CLI Commands

```bash
wireveil status                         # Live firewall, extension & DNS status
wireveil --json schema                  # Full machine-readable CLI schema
wireveil mode alert                     # Interactive alerts (or silent_allow / silent_deny)
wireveil lockdown allow <AppName>       # Exempt an app from Emergency Full Lockdown
wireveil lockdown on "reason"           # Activate Emergency Full Lockdown (⇧⌘L)
wireveil lockdown off                   # Release Emergency Full Lockdown
wireveil dns status                     # Encrypted DNS & split-DNS status
wireveil recover                        # Break-glass network/DNS recovery
```

---

## 4. Updating & Uninstalling

- **Automatic Updates:** Click **Wireveil → Check for Updates…** (Sparkle 2 updates automatically), or run `brew upgrade --cask wireveil`.
- **Clean Uninstall:** Choose **Help → Uninstall Wireveil…** inside the app (optionally keeping your rules in `~/Library/Application Support/Wireveil`), or run:
  ```bash
  brew uninstall --cask wireveil
  ```
- **Emergency Network Recovery:** If a misconfigured rule or Lockdown ever blocks your connection, run:
  ```bash
  wireveil recover
  ```
