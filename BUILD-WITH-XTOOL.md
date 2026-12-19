# Booster Pro iOS — build with xtool (NO Mac needed)

xtool (https://github.com/xtool-org/xtool) builds iOS apps on **Linux or Windows (WSL)**.
This folder is already in xtool's format (`Package.swift` + `xtool.yml`), so you only need to
set up xtool once and run one build command.

> ⚠️ The one unavoidable Apple requirement: xtool needs Apple's iOS SDK, which comes **only**
> from **Xcode.xip**. You download it **once** from Apple's site with a free Apple ID (just a
> browser download — no Mac). After that, every build is one command and takes minutes.
>
> This is also why I could not build it inside the cloud session: Apple's download site is not
> reachable from there and the file is ~15 GB.

---

## What you need (one-time)

- A **Windows PC** (we use WSL = Linux inside Windows) **or** any **Linux PC**.
- A **free Apple ID** (a throwaway one is fine) — only to download Xcode and later to sign.
- ~40 GB free disk (Xcode.xip is big).

---

## Step 1 — (Windows only) install WSL

Open **PowerShell as Administrator** and run:

```powershell
wsl --install
```

Restart when asked. This gives you **Ubuntu**. Open **Ubuntu** from the Start menu and set a
username/password. Do the rest of the steps inside that Ubuntu window.

(On a real Linux PC, skip this — just open a terminal.)

## Step 2 — install Swift 6.4

Follow https://swift.org/install/linux for your distro. For Ubuntu the short version:

```bash
# tools
sudo apt-get update
sudo apt-get install -y curl usbmuxd libimobiledevice-utils
# install swiftly (Swift's installer) then Swift 6.4
curl -O https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz
tar zxf swiftly-$(uname -m).tar.gz && ./swiftly init --quiet-shell-followup
. ~/.local/share/swiftly/env.sh
swiftly install 6.4
swift --version    # should say 6.4
```

## Step 3 — install xtool

```bash
curl -fL "https://github.com/xtool-org/xtool/releases/latest/download/xtool-$(uname -m).AppImage" -o xtool
chmod +x xtool
sudo mv xtool /usr/local/bin/
xtool --help
```

## Step 4 — download Xcode.xip (one time, in a browser)

1. Go to https://developer.apple.com/download/all/?q=Xcode
2. Sign in with your Apple ID, accept the licence.
3. Download **Xcode 27.1** → you get `Xcode.xip` (big). Note where it saved.
   - On Windows, if you downloaded it in Windows, it's reachable from Ubuntu at
     `/mnt/c/Users/<you>/Downloads/Xcode.xip`.

## Step 5 — set up xtool (login + SDK)

```bash
xtool setup
```

- **Login mode:** choose **1 (Password)** if you don't have a paid developer account
  (use a throwaway Apple ID to be safe). Choose **0 (API Key)** if you have the paid program.
- When asked **"Path to Xcode.xip"**, type the path from Step 4.
  xtool extracts it and builds the iOS SDK (one-time, takes a while).

Check it worked:

```bash
swift sdk list     # should list: darwin
```

## Step 6 — build the app

Copy this whole `Booster-Pro-iOS-xtool` folder into Ubuntu (e.g. your home folder), then:

```bash
cd Booster-Pro-iOS-xtool
xtool dev build          # builds Booster Pro for iOS
```

The built app/IPA is placed in the `xtool` build output folder (xtool prints the path).

## Step 7 — install on the iPhone

- **Over USB from this same PC:** connect the iPhone (unlock, "Trust This Computer"), then:
  ```bash
  xtool devices                 # confirm your iPhone shows up
  xtool dev run                 # builds, signs with your Apple ID, installs & launches
  ```
  On the iPhone: Settings → General → VPN & Device Management → Trust your Apple ID,
  and (iOS 16+) Settings → Privacy & Security → Developer Mode → On.

- Or build an `.ipa` and install with Sideloadly/AltStore on any PC (see INSTALL-iPhone.md).

> Free Apple ID signing lasts **7 days**, then re-run `xtool dev run` (one command) to refresh.
> A paid Apple Developer account ($99/yr) lasts a year and allows TestFlight.

---

## Notes

- `xtool.yml` sets the bundle ID (`com.mono.internet`), app icon and Info.plist.
- `Info.plist` keeps the same settings as the Android/Xcode build: display name **Booster Pro**,
  background **audio** mode (for the reload engine), portrait, dark UI.
- The app code is identical to the version pushed to GitHub — same black+yellow design,
  same license/activation against your Cloudflare backend.
