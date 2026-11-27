# 24. CODEX TASK — EXECUTE PHASE 1 ONLY

You are Codex operating on the developer's local Linux computer.

The user has authorized you to establish the development environment and initialize the Pendulum project.

Read the entire document to understand the future direction, but execute **Phase 1 only**.

Do not implement player movement, ropes, procedural generation, tricks, scoring, collectibles, ragdolls, themes or progression yet.

The developer will return, review your work and provide separate instructions for Phase 2.

## 24.1 Execution expectations

This is an implementation task, not a request for installation instructions.

Use available terminal and filesystem tools to perform the setup yourself.

Complete as much of the authorized work as possible without requiring developer interaction.

If a task requires elevated permissions, external approval, a physical device or an unavailable capability:

- Do not bypass security restrictions.
- Record the blocker.
- Continue with independent tasks where possible.
- Provide the exact remaining action required from the developer.

Do not stop after merely producing a proposed plan.

Do not perform destructive actions or overwrite existing work.

Do not alter unrelated projects or global development configurations unnecessarily.

Do not install paid software or introduce subscriptions.

## 24.2 Inspect the environment

Before installing anything, inspect:

- Linux distribution and version.
- CPU architecture.
- Available disk space.
- Current shell.
- Existing development tools.
- Existing Godot installation.
- Existing Java installation.
- Existing Android SDK installation.
- Existing Android platform-tools.
- Existing Git installation.
- Existing Android environment variables.
- Relevant user-local executable paths.
- Contents of `~/localhost/pendulum`, if it exists.

Reuse existing compatible installations.

Do not unnecessarily reinstall tools that already work.

Do not assume the distribution or available package manager.

Do not upgrade the operating system.

## 24.3 Establish the project directory

The required directory is:

`~/localhost/pendulum`

Create it if necessary.

Use this directory directly as the Git repository root and Godot project root.

Do not create a nested Pendulum project directory.

The directory name must be kebab-case: `pendulum`.

The human-readable Godot project name must be `Pendulum`.

If existing files are present, inspect and preserve them.

## 24.4 Install Godot

Install the latest appropriate stable Godot 4 release.

Requirements:

- Standard non-.NET edition.
- Correct Linux architecture.
- Official distribution source.
- No beta, release candidate or development builds.
- A consistent installation location.
- Accessible through the terminal using `godot`, or another documented executable path.
- Usable through the graphical desktop environment.

Prefer a user-local installation where practical.

Verify the installed version.

Record the exact version and installation location.

Use the official Godot website:

https://godotengine.org/download/linux/

Consult the corresponding version of the official documentation.

Verify official checksums where available.

Do not build Godot from source.

## 24.5 Install supporting tools

Ensure the following are available:

- Git.
- A reliable download utility such as curl or wget.
- ZIP extraction utilities.
- OpenJDK 17, unless the selected Godot release specifically recommends a different version.
- Android SDK command-line tools.
- Android SDK platform-tools, including ADB.
- Required Android SDK build-tools.
- Required Android SDK platform packages.
- Any additional SDK packages explicitly required by the selected Godot version.

Python 3 may be reused or installed if needed for setup automation.

Android Studio is optional.

Prefer the command-line SDK installation if it provides a complete and reliable development environment.

Do not install:

- Unity.
- Unreal Engine.
- The .NET SDK solely for Pendulum.
- Unnecessary Gradle distributions.
- Blender or audio-production tools that are not yet required.
- Third-party Godot plugins.
- Android emulator images unless there is a specific demonstrated need.

The developer has a physical Android device for later testing.

Use official Google Android SDK sources and version-matched Godot documentation.

References:

https://developer.android.com/studio

https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

Verify the exact Android SDK package versions required by the selected Godot release rather than relying on outdated hardcoded values.

Handle SDK licenses through the supported installation workflow. If explicit developer acceptance is required and cannot be obtained, report the blocker.

## 24.6 Configure the Android development environment

Configure Godot to locate:

- Java SDK.
- Android SDK.
- Required Android build tools.
- Debug signing configuration.

Use a dedicated user-local Android SDK directory if no suitable SDK installation exists.

Configure environment variables only where necessary.

Preserve existing shell configuration.

If modifying shell startup files:

- Inspect their contents first.
- Add only minimal required configuration.
- Avoid duplicate entries.
- Record the exact changes.

Do not place machine-specific absolute paths into tracked project files.

Ensure ADB and relevant SDK tools are callable.

Verify:

- Godot version.
- Java version.
- Git version.
- ADB version.
- Android SDK installation.
- Required SDK packages.

## 24.7 Install Godot export templates

Download and install the official export templates matching the exact installed Godot version.

Ensure the Android debug export template is available.

Verify that Godot recognizes the installed templates.

Do not mix engine and export-template versions.

Do not compile custom export templates.

Do not enable a custom Gradle build unless it is required for a working debug export.

## 24.8 Initialize version control

Initialize a Git repository inside `~/localhost/pendulum` if one does not already exist.

Use `main` for the initial branch when creating a new repository.

Do not create a remote repository.

Do not push anything to GitHub or another hosting service.

Create an appropriate `.gitignore` covering:

- Godot's generated `.godot/` directory.
- Generated APK and AAB files.
- Build output directories.
- Temporary files.
- Local editor configuration.
- Export credentials.
- Keystores and signing secrets.
- Other machine-specific artifacts.

Preserve Godot source files, relevant `.uid` files, assets, scenes, scripts and portable project settings.

Track Android export configuration only if it does not contain credentials or machine-specific information.

If the developer's Git identity is already configured, reuse it.

Do not invent a Git identity or globally modify one.

If Git identity is missing, report that an initial commit requires the developer's configuration.

## 24.9 Create the Godot project

Create a minimal, valid Godot 4 project with the following configuration:

**Project name:** Pendulum

**Renderer:** Compatibility

**Perspective:** 2D

**Orientation:** Landscape

**Reference viewport:** 1280 × 720, or an equivalent sensible landscape resolution.

Use appropriate stretch and scaling settings so the project can support different Android screen sizes and aspect ratios.

The reference viewport is a logical development resolution, not a requirement to render every device at that physical resolution.

Use GDScript rather than C#.

Do not add external dependencies.

Do not introduce an application framework, service container or other elaborate architecture.

## 24.10 Initial repository structure

Use a minimal structure resembling:

```
pendulum/
├── project.godot
├── export_presets.cfg
├── README.md
├── AGENTS.md
├── .gitignore
├── docs/
│   ├── game-design.md
│   ├── roadmap.md
│   └── development-log.md
├── scenes/
│   └── main.tscn
└── scripts/
```

Create directories only as they become useful.

Additional directories for assets, tests, resources and gameplay-specific systems may be introduced in subsequent phases.

Generated builds may be placed in an ignored `builds/` directory.

Do not create dozens of empty directories or speculative architectural layers.

## 24.11 Create a smoke-test scene

Create a minimal scene demonstrating that the project runs correctly.

The scene should display:

- A simple background.
- The text `Pendulum`.
- The text `Development build — Phase 1`.
- A small interactive button that visibly responds to input.

The button may toggle a label or change its own appearance.

The purpose is to verify:

- Rendering.
- Scene loading.
- Font rendering.
- UI layout.
- Desktop input.
- Touch input readiness.
- Landscape presentation.

This is not the final main menu.

Do not spend time on sophisticated visual design.

Do not generate character assets, sound effects or gameplay systems.

Set the smoke-test scene as the project's main scene.

## 24.12 Configure Android export

Create a working Android debug export preset.

Use a temporary application ID such as:

`com.pendulum.prototype`

This is provisional and must be reconsidered before public distribution.

Configure:

- Application display name: Pendulum.
- Landscape orientation.
- ARM64 support.
- Additional architectures only if useful and supported.
- Debug signing.
- A sensible minimum Android version based on the selected engine's requirements.
- Required Android SDK and build-tool compatibility.

Use the engine's standard Android export workflow.

Do not request unnecessary Android permissions.

Do not configure production signing.

Do not generate or commit a production signing key.

Store debug signing credentials outside the Git repository.

## 24.13 Add project documentation

Create the following documentation.

### README.md

Include:

- Project overview.
- Current development status.
- Installed Godot version.
- Java and Android SDK requirements.
- How to open the project in Godot.
- How to run the project on the desktop.
- How to export an Android debug APK.
- How to install the APK using ADB.
- Repository structure.
- Links to the game design and roadmap.
- Any remaining setup requirements.

### AGENTS.md

Create concise persistent instructions for future Codex sessions.

Include:

- Project name and scope.
- Required development stack.
- Reference to `docs/game-design.md`.
- Reference to `docs/roadmap.md`.
- Coding conventions.
- Prototype-first development principles.
- Requirement to implement only the currently authorized phase.
- Requirement to document significant technical decisions.
- Requirement to keep the project playable.
- Requirement to test relevant changes.
- Requirement to avoid premature architecture.
- Requirement to preserve established gameplay decisions.
- Requirement to treat open design questions as experimental.
- Requirement not to add dependencies, paid services or unrelated system changes without justification.

Keep this file concise rather than duplicating the full design document.

### docs/game-design.md

Persist the complete game design portion of this handoff.

Include the established decisions and open questions.

Ensure that the endless procedural gameplay requirement, collectible progression and future-only campaign scope are clearly recorded.

### docs/roadmap.md

Persist the complete phased development roadmap.

Mark Phase 1 as the current milestone until its acceptance criteria have been verified.

Do not mark later phases as started.

### docs/development-log.md

Create an initial development log containing:

- Date.
- Phase.
- Completed tasks.
- Installed tool versions.
- Important technical decisions.
- System configuration changes.
- Tests performed.
- Results.
- Known blockers.
- Remaining tasks.

Do not include secrets or credentials.

The log will provide continuity between future ChatGPT and Codex sessions.

## 24.14 Verify the desktop project

Perform a Godot project import and validation.

Use the installed Godot executable and the appropriate command-line flags for that version.

Example commands:

```
godot --headless --path "$HOME/localhost/pendulum" --editor --import
```

```
godot --headless --path "$HOME/localhost/pendulum" --quit-after 120
```

Verify the actual supported syntax before executing.

Check:

- Project configuration validity.
- Scene loading.
- GDScript syntax.
- Missing resources.
- Import failures.
- Runtime errors.

Where possible, open and run the project graphically as an additional smoke test.

Do not claim that visual inspection or interactive testing was performed if the environment did not permit it.

## 24.15 Export and verify an Android debug APK

Create the ignored output directory:

`~/localhost/pendulum/builds/`

Export a debug APK to:

`~/localhost/pendulum/builds/pendulum-debug.apk`

Use a working Godot Android export preset.

An example export command is:

```
godot --headless \
  --path "$HOME/localhost/pendulum" \
  --export-debug "Android" \
  "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
```

Adjust the executable path or preset name as required.

Verify:

- The export command succeeds.
- The APK exists.
- The APK is nonempty and structurally valid.
- Android package metadata matches the configured application.
- The debug signature is valid using available Android SDK verification tools.
- ARM64 support is present.
- Landscape configuration is present where applicable.

Record the APK's path and size.

Do not fabricate successful build results.

If export fails, investigate and resolve the problem within the authorized setup scope.

If a blocker remains, document the actual error and the precise remaining action.

## 24.16 Physical Android device testing

Check whether an Android device is already connected and authorized using ADB.

If a suitable device is connected and authorized, the developer has approved installation of this project's debug build for smoke testing.

Install the APK without modifying unrelated applications.

Launch Pendulum and check for obvious startup failures where possible.

If no device is connected or USB debugging authorization is unavailable:

- Do not wait indefinitely.
- Do not attempt to bypass authorization.
- Complete the remaining Phase 1 tasks.
- Clearly document that physical-device testing remains pending.

Provide the developer with the exact command needed to install the build later.

For example:

```
adb install -r "$HOME/localhost/pendulum/builds/pendulum-debug.apk"
```

If multiple devices are connected, do not arbitrarily select one.

Document how the developer can identify and select the intended device.

## 24.17 Initial Git commit

Review the repository for:

- Accidentally tracked generated files.
- Credentials.
- Unnecessary binaries.
- Machine-specific absolute paths.
- Unrelated files.
- Incomplete documentation.

If Git identity is configured and the repository is ready, create an initial commit with a message such as:

`chore: initialize Pendulum Godot project and Android toolchain`

The actual installed toolchain is external to the repository. The commit should contain the project, portable configuration and documentation.

Do not commit the Android SDK, Godot executable, export templates or generated APK.

Do not push to a remote.

## 24.18 Final Phase 1 report

When finished, provide a structured report containing:

### Environment

- Linux distribution.
- Installed Godot version.
- Godot installation path.
- Java version.
- Android SDK location.
- Android SDK package versions.
- ADB version.
- Git version.

### Project

- Project directory.
- Repository status.
- Important files created.
- Renderer.
- Viewport configuration.
- Android application ID.

### Verification

For each item, explicitly report passed, failed or not tested:

- Godot installation.
- Export template installation.
- Java configuration.
- Android SDK configuration.
- Project import.
- Script and scene validation.
- Desktop runtime.
- Graphical smoke test.
- Android debug export.
- APK validation.
- Physical Android installation.
- Android runtime.
- Initial Git commit.

### Build

- APK location.
- APK size.
- Exact export command.
- Exact installation command.

### Decisions and changes

- Provisional technical decisions.
- Changes made outside the project directory.
- Any modifications to shell configuration.
- Any packages installed.
- Any deviations from these instructions.

### Blockers

- Incomplete tasks.
- Actual errors.
- Required developer actions.
- Anything that could not be verified.

### Next milestone

Confirm that the next intended phase is:

**Phase 2 — Fundamental swinging physics**

Do not begin implementing Phase 2.

Update `docs/development-log.md` with the final report.

Mark Phase 1 complete only if the required environment, project and APK acceptance criteria have actually been satisfied.

Physical-device testing may remain explicitly pending if the phone was unavailable.

Finish by opening the Godot project in the graphical editor if the environment supports doing so.

The developer should return to a working, understandable project that is ready for its first gameplay implementation.

---

# 25. Final instructions

Execute Phase 1 now.

Do not merely describe how the developer could complete it.

Work independently on reversible and authorized setup tasks.

Use reasonable technical judgment.

Document uncertainties instead of pretending they have been resolved.

Do not implement future phases.

The goal of this session is a functioning Godot project and Android development environment, not a playable version of Pendulum.

The next development session will focus exclusively on making swinging feel good.