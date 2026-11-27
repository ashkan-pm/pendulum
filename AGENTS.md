# Pendulum

Android-first endless 2D physics arcade game, landscape. Use standard Godot 4
(non-.NET), Compatibility renderer and statically typed GDScript.

Read `docs/game-design.md`, `docs/roadmap.md`, and `docs/development-log.md` before
changes. Implement only the phase explicitly authorized by the developer.
Phase 1 authorizes environment setup and a smoke scene only; Phase 2 needs new instructions.

- Use snake_case for files, variables and functions; PascalCase for classes.
- Prefer small native Godot scenes, focused scripts, explicit types and clear state ownership.
- Keep a playable baseline. Test relevant imports, scripts and runtime; export Android when appropriate.
- Prototype first; expose experimental tuning in the inspector. Avoid premature architecture.
- Preserve established controls, endless procedural scope, momentum and scoring decisions.
  Treat open questions as reversible experiments, documenting significant decisions and evidence.
- Update the development log with changes, validation, actual failures and remaining work.
- Do not add dependencies, paid services or unrelated system changes without concrete justification
  and required user authorization. Never commit generated builds, caches, signing secrets or toolchains.
- Keep portable settings in Git and machine paths in local editor settings/environment.
