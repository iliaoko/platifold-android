# Platifold — Android app (Capacitor WebView wrapper)

This repository packages the Platifold web game (`www/`) as an installable Android app.
A GitHub Actions workflow builds the APK automatically, so users only need to download and install one file.

## How to publish (zero local setup)

1. Create a new GitHub repository and upload **all files of this folder** (keep the `.github` folder).
2. Go to the **Actions** tab → **Build Android APK** → wait for the green check.
3. Open the finished run and download the **Platifold-APK** artifact, unzip it and install `app-debug.apk` on Android.
4. Optional: create a tag like `v1.0.0` and push it — the APK is also attached automatically to a GitHub Release.

## Updating the game

Replace the contents of `www/` with the new `dist` build of Platifold and commit. The workflow rebuilds the APK.

## Local build (optional, needs Android Studio / JDK 21)

```bash
npm install
npx cap sync android
cd android && ./gradlew assembleDebug
```

App id: `com.iliaoko.platifold` · App name: `Platifold`

Creator / Developer: Ilia Oko — https://t.me/iliaoko

## v1.2 notes (Android)

- Both orientations supported: the WebView activity has no fixed `screenOrientation`, the game HUD reflows for portrait/landscape via CSS media queries and the canvas resizes on `orientationchange`.
- `adjustMarginsForEdgeToEdge: "force"` in `capacitor.config.json` makes Capacitor inset the WebView for the status/navigation bars on Android 15+ (edge-to-edge enforced), so the HUD never sits under the system bars. The web CSS also keeps `env(safe-area-inset-*)` padding as a second layer.
- Built-in offline world map (`data/world-data.js`) — the app no longer needs any network access for the world map.

## v1.3 notes

- New launcher icon (Platifold brand pixel artwork) generated for all mipmap densities, including adaptive foreground and round icon, with `#1B2024` adaptive background.
- Offline world map expanded to a 360x180 grid with 174+ countries and islands (incl. Cuba); no network needed.
- Tested layouts in portrait and landscape on phone-sized viewports.

## v1.4 notes

- Railway system, faster base pace (+25%), AI naval/port fixes, lighter glass/neu effects, new menu background, language flags and hidden developer shortcut (Ctrl+Alt+N then Space; master key still required).

## v1.5 notes

- Built from Platifold v1.5 (build PF-20261231-EC337F): victory screen now has a "Continue & conquer the map" button, and saves use a validated v2 format (incompatible old saves are rejected with a message instead of crashing).
