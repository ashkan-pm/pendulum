# Pendulum

An Android-first, landscape, side-view 2D endless physics arcade project.
Current milestone: **Phase 1 complete — environment and project initialization**.
Desktop and APK checks pass; physical Android testing is pending because no device was connected.
Only a rendering/input smoke scene is implemented. Gameplay starts in a separately authorized Phase 2.

## Toolchain

- Godot **4.7.2 stable**, standard non-.NET Linux x86_64, Compatibility renderer.
- OpenJDK **17** (Eclipse Temurin).
- Android SDK: platform-tools ≥35, build-tools **36.1.0**, platform **36**,
  command-line tools, CMake **3.10.2.4988404**, NDK **29.0.14206865**.
- Git and ZIP utilities. No third-party project dependencies.

Use the exact verification results and machine installation locations in
[the development log](docs/development-log.md). Toolchains are external to Git.
Official references: [Godot download](https://godotengine.org/download/linux/),
[Godot 4.7 Android setup](https://docs.godotengine.org/en/4.7/tutorials/export/exporting_for_android.html),
[Android tools](https://developer.android.com/studio).

## Open and run

User-local executable (available as `godot` in a newly opened shell):

```sh
"$HOME/.local/bin/godot" --editor --path "$HOME/localhost/pendulum"
"$HOME/.local/bin/godot" --path "$HOME/localhost/pendulum"
```

Press **F6** for the current scene or **F5** for the project in Godot.
Click or tap **Test input** to toggle the status label; press it again to reset.
The reference viewport is 1280 × 720, using `canvas_items` scaling and `expand`
aspect so extra screen area is available on wider displays. Android orientation is landscape.
This is a setup smoke scene, not a main menu.

## Validate and export

```sh
"$HOME/.local/bin/godot" --headless --path "$HOME/localhost/pendulum" --editor --import
"$HOME/.local/bin/godot" --headless --path "$HOME/localhost/pendulum" --quit-after 120
mkdir -p "$HOME/localhost/pendulum/builds"
touch "$HOME/localhost/pendulum/builds/.gdignore"
"$HOME/.local/bin/godot" --headless --path "$HOME/localhost/pendulum" --export-debug "Android" "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
```

The preset uses the standard prebuilt APK workflow, ARM64 only, and temporary ID
`com.pendulum.prototype`. Reconsider that ID before publishing. Debug signing is
local to the user's Godot settings, outside this repository. No production signing
or custom Gradle build is configured. No optional Android permissions are requested.
A project-generated geometric placeholder icon is used for setup; final branding is deferred.

## Install on a phone

Enable developer options and USB debugging, connect the phone and accept its authorization prompt.

```sh
adb devices -l
adb install -r "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
adb shell monkey -p com.pendulum.prototype -c android.intent.category.LAUNCHER 1
```

With multiple devices, use `adb -s SERIAL` for each command. Only replace this project's
own debug build. Physical-device verification may be pending; consult the development log.

## Repository

- `project.godot` — portable engine, viewport and main-scene settings.
- `export_presets.cfg` — portable Android debug export configuration.
- `assets/icon.svg` — generated geometric placeholder; no third-party asset sources.
- `scenes/main.tscn`, `scripts/main.gd` — smoke scene and typed button handler.
- `AGENTS.md` — concise instructions for future development sessions.
- [Game design](docs/game-design.md) — complete design, established decisions and open questions.
- [Roadmap](docs/roadmap.md) — all development phases; later phases remain unstarted.
- [Development log](docs/development-log.md) — setup results, decisions and remaining actions.
- `docs/phase-1-handoff.md` — original detailed setup instructions.
- `builds/` — ignored local APK output; `.godot/` — ignored import/editor cache.

Next intended milestone: **Phase 2 — Fundamental swinging physics**. Do not begin it
without the developer's separate instructions.
