# Development log

## 2026-11-27 — Phase 1: development environment and project initialization

Status: **Complete** — environment, desktop and APK acceptance criteria passed. Physical-device testing remains pending. Later phases have not started. The source handoff is
preserved in `game-design.md`, `roadmap.md` and `phase-1-handoff.md`.

### Environment inspection

- Ubuntu 22.04.5 LTS (Jammy), Linux x86_64, zsh; approximately 90 GiB free initially.
- Empty project directory; no existing work was overwritten.
- Git 2.34.1 reused, with the developer's already configured identity.
- curl, unzip and Python 3 reused. No Java or Godot installation found.
- Existing distro ADB 1.0.41 / 28.0.2-debian at `/usr/lib/android-sdk/platform-tools/adb`.
  This old system installation is preserved; a current user-local SDK takes priority in new shells.
- Graphical desktop available (`DISPLAY=:0`, Wayland session); Intel UHD Graphics,
  Mesa 23.2.1 OpenGL 4.6 used successfully by Godot's Compatibility renderer.
- No Android device connected when initially checked with `adb devices -l`.

### Completed project work

- Initialized Git directly at the project root, branch `main`; no remote configured.
- Created minimal native Godot project, 1280 × 720 logical viewport, `canvas_items`
  scaling, `expand` aspect, Compatibility renderer and landscape orientation.
- Created a centered smoke scene with the requested title, phase label and toggle button.
- Used explicitly typed GDScript; a standard Button accepts touch via mouse emulation.
- Created ARM64-only debug export preset with provisional ID `com.pendulum.prototype`.
- Preserved all design sections, all twelve roadmap phases and the detailed setup handoff.
- Created README and concise AGENTS instructions; ignored builds, caches and signing secrets.
- No gameplay, external project dependencies, production keys, custom Gradle build or remote services.

### Toolchain decisions and sources

- Godot 4.7.2 stable standard x86_64 selected from the official Linux download page.
- Installed at `~/.local/opt/godot-4.7.2/Godot_v4.7.2-stable_linux.x86_64`, symlink
  `~/.local/bin/godot`, desktop launcher `~/.local/share/applications/org.godotengine.Godot.desktop`.
- Exact reported version: `4.7.2.stable.official.ed1daf0bf`.
- Engine ZIP SHA-256 verified against the official GitHub release metadata:
  `cadd3204e728a35d3f13adb7fd0d7902636b79f6b95c40c265eb73b6c35329e4`.
- Official versioned Android documentation lists platform 35, build-tools 35.0.1
  and NDK r28b. Inspection of the **4.7.2 release source** instead found compile/target
  SDK 36, build-tools 36.1.0, NDK 29.0.14206865 and minimum SDK 24. Follow the
  release's own requirements; the prebuilt APK workflow does not compile native code.
- Use OpenJDK 17 as recommended by Godot. Java, SDK and signing paths stay outside Git.
- SDK licenses explicitly authorized by the developer in this chat.

Sources:
- https://godotengine.org/download/linux/
- https://github.com/godotengine/godot-builds/releases/tag/4.7.2-stable
- https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_android.html
- https://github.com/godotengine/godot/blob/4.7.2-stable/platform/android/java/app/config.gradle
- https://github.com/godotengine/godot/blob/4.7.2-stable/platform/android/export/export_plugin.cpp
- https://developer.android.com/studio

### Verification so far

- **Passed:** Godot executable version and checksum.
- **Passed:** project import, scene and typed GDScript validation.
- **Passed:** headless desktop run for 120 iterations, no runtime errors.
- **Passed:** graphical scene run using the real OpenGL driver at 1280 × 720;
  injected mouse press/release at the Button's actual rectangle changed the label.
- **Passed:** visually inspected rendered viewport PNG, `builds/smoke-desktop.png`.
- The first import warned that Android build-tools were absent while SDK installation
  was still pending; this did not affect successful project import or desktop execution.
- Physical phone input and Android runtime remain untested; no device available.

### Additional setup and validation

- OpenJDK Temurin 17.0.21.1+2 installed user-locally at
  `~/.local/opt/jdk-17.0.21.1+2`; both `java` and `javac` verified.
- JDK archive SHA-256 verified against Adoptium's API metadata:
  `0b0ac5eab6db6abaec68c9913bcddb31321e5da411c45073d520d9c125e6f7b4`.
- Android command-line tools 22.0 (`15859902`) installed in
  `~/Android/Sdk/cmdline-tools/latest`; Google's published ZIP SHA-256 verified:
  `4e4c464f145a7512b57d088ac6c278c03c9eea610886b35a5e0804e74eedf583`.
- Google's supported `sdkmanager --licenses` workflow completed with user-authorized acceptance.
  The latest tool warns that sdkmanager is deprecated in favor of Android CLI, but the
  requested supported sdkmanager commands remain operational.
- Created `~/.config/pendulum/toolchain.sh` defining `JAVA_HOME`, `ANDROID_HOME` and
  a toolchain PATH. Appended only a comment and conditional source line to `~/.zshrc`.
  Existing `.profile` already supports `~/.local/bin` and was not modified.
- Backed up `.zshrc` to `~/.cache/pendulum-setup/zshrc.before-pendulum` and the initial
  Godot editor settings to `~/.cache/pendulum-setup/editor_settings.before-android.tres`.
- Configured Java and Android paths in `~/.config/godot/editor_settings-4.7.tres`.
  Godot created its standard debug key in `~/.local/share/godot/keystores/debug.keystore`.
  Local settings and debug key permissions restricted to the user. No production key created.
- **Passed:** synthetic screen-touch press/release toggled the native Button at 1600 × 720;
  visually inspected `builds/smoke-wide-touch.png`. This is desktop touch emulation,
  not proof of phone behavior.
- Network interruptions during downloads were resolved using resumed transfers and
  independently checked archive checksums. Large archives were split into byte ranges
  and reassembled before verification. Setup automation and logs live only in the external
  `~/.cache/pendulum-setup` directory.
- A setup-helper stdin type error was fixed before rerunning the SDK license/install workflow;
  no project runtime failure was involved.
- Downloaded Google's NDK archive separately from SDK Manager to avoid blocking the smaller
  export tools behind the largest package. Its official repository checksum is checked before extraction.

### Final Phase 1 report

#### Environment

| Component | Verified installation |
| --- | --- |
| OS / architecture | Ubuntu 22.04.5 LTS, Linux 6.8.0-149-generic, x86_64; zsh |
| Godot | 4.7.2.stable.official.ed1daf0bf, standard non-.NET |
| Engine path | `~/.local/opt/godot-4.7.2/Godot_v4.7.2-stable_linux.x86_64` |
| CLI / desktop | `~/.local/bin/godot`; user-local desktop launcher |
| Templates | `~/.local/share/godot/export_templates/4.7.2.stable`, all official standard templates |
| Java | Eclipse Temurin OpenJDK / javac 17.0.21.1+2 in `~/.local/opt/jdk-17.0.21.1+2` |
| Android SDK | `~/Android/Sdk` |
| Command-line tools | 22.0.0 (Google archive 15859902) |
| Platform-tools / ADB | 37.0.3-16887417; ADB protocol version 1.0.41 |
| Build-tools | 36.1.0 |
| Android platform | android-36 revision 2 |
| CMake | 3.10.2.4988404 (CMake 3.10.2) |
| NDK | r29 / 29.0.14206865; bundled Clang 21.0.0 executable verified |
| Git | 2.34.1; existing developer identity reused |

All six SDK packages appear in `sdkmanager --list_installed`. Command-line tools
and the NDK were extracted from official verified archives and registered with native
Android local-package XML metadata derived from their actual revisions and the SDK's
accepted license. The NDK's 37 symbolic links were restored from the archive. A partial
SDK Manager NDK directory containing only installer metadata was preserved in the setup cache
before replacing it with the complete installation. Other SDK packages used SDK Manager.

Template archive SHA-256 verified:
`f298490b8d44d934be425a5a65a51bf15f422428b229a06a6e11d9ffea248011`.
NDK archive official repository SHA-1 verified:
`87e2bb7e9be5d6a1c6cdf5ec40dd4e0c6d07c30b`.

#### Project

- Root: `~/localhost/pendulum`, used directly for Godot and Git.
- Local Git branch `main`; initial commit contains only portable source, configuration
  and documentation. No remote, push, SDK, engine, templates, APK or signing material in Git.
- Files: `project.godot`, `export_presets.cfg`, `scenes/main.tscn`, typed `scripts/main.gd`
  and its `.uid`, `assets/icon.svg` and its import settings, README, AGENTS and design/roadmap/log.
- Renderer: Compatibility (`gl_compatibility`) on desktop and mobile.
- Viewport: 1280 × 720 logical size, `canvas_items` scaling, `expand` aspect, landscape.
- ETC2/ASTC texture import enabled as required by Android export.
- Android app: `com.pendulum.prototype`, display name Pendulum, version 0.1.0/code 1,
  ARM64 only, minimum API 24, target/compile API 36. API values come from the prebuilt template.
- Native Button supports click, keyboard focus/activation via Godot's standard UI, and
  touch-to-mouse input. Only mouse and synthetic touch were exercised in this session.
- `assets/icon.svg` is a small project-generated geometric placeholder created in this
  session to satisfy the exporter. No third-party assets or final art direction introduced.
- A local ignored `builds/.gdignore` prevents output screenshots being imported;
  the export preset also excludes `builds/*` and documentation.

#### Verification

| Check | Result | Evidence / limitation |
| --- | --- | --- |
| Godot installation | Passed | Official archive checksum, executable reports expected version |
| Export templates | Passed | Exact engine match, official checksum, recognized by successful export |
| Java configuration | Passed | java/javac version, Godot signing succeeds |
| Android SDK configuration | Passed | Installed-package inventory, current ADB, working build/signing tools |
| Project import | Passed | Headless import exits 0; final logs contain no errors |
| Script and scene validation | Passed | Typed script and main scene load without errors |
| Desktop runtime | Passed | Headless main scene runs 120 iterations without runtime errors |
| Graphical smoke test | Passed | Real OpenGL rendering; injected click toggles label; viewport PNG inspected |
| Touch / wide layout readiness | Passed | Synthetic screen touch at 1600 × 720 toggles label; PNG inspected |
| Android debug export | Passed | Final export exits 0; no exporter errors |
| APK validation | Passed | ZIP integrity, v2/v3 signature, ARM64 library, manifest metadata and 16 KB alignment |
| Physical Android installation | Not tested | No connected authorized device in both initial and final ADB checks |
| Android runtime | Not tested | Requires the physical device |
| Initial Git commit | Passed | Created after report finalization; inspect `git log -1` for its hash |

The GUI checks used real desktop rendering and programmatically injected events,
not a human pressing the screen. No physical-device success is claimed.

#### Build

- APK: `~/localhost/pendulum/builds/pendulum-debug.apk`.
- Size: **28,255,015 bytes** (26.95 MiB).
- SHA-256: `39e75cf82469d137522bfa389bffc346a4ec51ed9b298bf0f3404434e77bcf3d`.
- APK package ID, label, debuggable flag, API 24/36, landscape and ARM64 verified using `aapt2`.
- Manifest requests **no Android permissions**.
- `apksigner verify --verbose` passed; signature schemes v2 and v3 enabled.
- `zipalign -c -P 16 4` passed (including 16 KB native-library page alignment).
- No smoke-test screenshots or documentation were packed into the APK.

Exact export command:

```sh
"$HOME/.local/bin/godot" --headless --path "$HOME/localhost/pendulum" --export-debug "Android" "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
```

Exact installation command, after connecting and authorizing the phone:

```sh
"$HOME/Android/Sdk/platform-tools/adb" install -r "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
```

List devices using `"$HOME/Android/Sdk/platform-tools/adb" devices -l`.
With multiple devices, insert `-s SERIAL` before `install`; do not select one arbitrarily.
Launch using the app icon, or:

```sh
"$HOME/Android/Sdk/platform-tools/adb" shell monkey -p com.pendulum.prototype -c android.intent.category.LAUNCHER 1
```

#### Decisions, changes and resolved issues

- All new installations are user-local. No apt packages, OS upgrade, privilege escalation,
  system Java/ADB replacement, Gradle distribution, emulator, .NET SDK or paid software.
- External changes are limited to the toolchains, export templates, Godot editor settings,
  debug key, desktop launcher, setup cache/backups, toolchain environment file and the
  two appended `.zshrc` lines described above. Existing `.profile` unchanged.
- The first export rejected explicit min/target SDK overrides because they require Gradle;
  removing overrides preserves the intended standard prebuilt workflow. API 24/36 then
  verified directly in the exported manifest. ETC2/ASTC import was also enabled.
- An exporter error for a missing project icon, despite an exit-0 APK, was eliminated by the
  minimal SVG placeholder. Final import, runtime and export logs were checked for errors.
- Official versioned docs lag the selected release's SDK requirements; release source and
  actual APK metadata provided the final values. This is documented, not silently hardcoded.
- The official template exporter omits the unused `themed_icon.xml` file while leaving an
  unused resource-table entry. `aapt2 dump badging` warns about it but exits successfully;
  the actual launcher icon exists, ZIP/signature/manifest/alignment checks pass. No custom
  engine/template patch was introduced for this nonfatal upstream template limitation.
- Setup-helper download/installation interruptions were resolved, checksums verified and
  stale partial NDK metadata preserved. SDK registration now lists every installed package.
- Large temporary download archives and duplicate range chunks are removed after successful
  verification; setup metadata, logs, settings backups and the generated APK remain available.

#### Blockers and remaining developer actions

No environment, desktop or APK-export blockers remain. Connect the Android phone,
enable/authorize USB debugging and run the install command above, then open Pendulum
and tap the button to verify physical input and runtime. Android 7.0/API 24 or newer
and ARM64 are required. Optional themed-launcher behavior remains unverified on a phone.

#### Next milestone

**Phase 2 — Fundamental swinging physics** is next, but has **not started** and requires
separate developer instructions. Phase 1 acceptance criteria are satisfied with physical
Android testing explicitly pending. The project is left open in Godot's graphical editor.
