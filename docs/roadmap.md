# Pendulum development roadmap

Current milestone: Phase 1 — complete. Environment, desktop and valid Android debug APK verified.
Physical Android device testing remains pending (no connected device).
Next intended milestone: Phase 2 — Fundamental swinging physics; requires separate authorization.
Later phases are not started.

# 22. Development roadmap

## Phase 1 — Development environment and project initialization

**Objective:** Establish a verified Godot development environment capable of running and exporting a basic Android application.

Deliverables:

- Godot installed.
- Android toolchain installed.
- Matching export templates installed.
- Git repository initialized.
- Minimal Godot project created.
- Landscape configuration established.
- Android debug export configured.
- Basic smoke-test scene.
- Development documentation.
- Verified debug APK.

No gameplay implementation.

Detailed execution instructions appear in Section 24.

**Acceptance criteria:** The project opens in Godot, runs on the desktop and can produce a valid Android debug APK.

---

## Phase 2 — Fundamental swinging physics

**Objective:** Establish a satisfying core movement mechanic.

Implement:

- A simple player physics body.
- Gravity.
- Fixed overhead anchors.
- Rope attachment and detachment.
- Rope-length constraints.
- Swinging.
- Momentum preservation.
- Ground collision and failure.
- Immediate restart.
- Basic keyboard and touch input.
- A small fixed test environment.

Start with instantaneous attachment to isolate swinging physics.

A fixed environment is a development test fixture, not a game level.

Add debug visualization for:

- Velocity.
- Speed.
- Rope length.
- Current anchor.
- Relevant physics state.

Evaluate whether natural physics provide sustainable and enjoyable movement.

**Acceptance criteria:** The player can repeatedly swing, release, fly and attach to anchors without instability or unexplained velocity changes.

---

## Phase 3 — Intelligent anchor selection and travelling hook

**Objective:** Complete the fundamental traversal mechanic.

Implement:

- Automatic anchor ranking.
- Anchor highlighting.
- Selection stability.
- Range constraints.
- Locked targets.
- Travelling grappling hook.
- Rope extension visualization.
- Attachment at actual arrival time.
- Natural catch-related momentum preservation and loss.
- Anchor skipping.
- Failure during unsuccessful attachment attempts.

Use the existing fixed test environment to isolate these mechanics.

**Acceptance criteria:** The player can deliberately skip anchors, anticipate hook travel time and distinguish good catches from bad catches through movement alone.

---

## Phase 4 — Endless procedural gameplay

**Objective:** Transform the traversal prototype into an endless playable game.

Implement:

- Seeded procedural anchor generation.
- Randomized horizontal spacing.
- Randomized vertical positioning.
- Conservative generation constraints.
- Generation ahead of the player.
- Removal of irrelevant anchors.
- Basic camera following and look-ahead.
- Continuous world traversal.
- Reliable restart with fresh generation.
- Fixed-seed debugging support.

Introduce basic distance or traversal-based scoring if useful for testing.

Run extended sessions to investigate:

- Whether momentum is sustainable.
- Whether generation produces unfair situations.
- Whether anchor selection remains intuitive.
- Whether performance deteriorates during long runs.

**Acceptance criteria:** The player can continue swinging indefinitely until making a mistake, with varied but reasonably fair anchor arrangements.

---

## Phase 5 — Aerial tricks and final input architecture

**Objective:** Implement the complete player control scheme.

Implement:

- Rope and trick triggers.
- Three-button trick selector.
- Persistent trick selection.
- Reliable simultaneous touch handling.
- Explicit gameplay state machine.
- Backflip.
- Frontflip.
- Layout flip.
- Trick initiation, maintenance and release.
- Angular velocity and provisional posture recovery.
- All rope/trick input restrictions.

Use simple visual placeholders for body poses.

**Acceptance criteria:** The player can perform single and multiple flips, change trick selection without interrupting existing actions and deliberately trade airtime for recovery time.

---

## Phase 6 — Scoring and risk-reward systems

**Objective:** Make skilled performance measurable and rewarding.

Implement:

- Basic traversal scoring.
- Trick recognition.
- Rotation counting.
- Pending combo points.
- Successful recovery detection.
- Confirmed score.
- Skipped-anchor bonuses.
- Close-call bonuses.
- Crash handling.
- Basic score HUD.
- Local personal bests.
- Protection against obvious scoring exploits.

Investigate the impact of catch posture and smoothness on momentum.

Do not introduce score deductions for poor successful catches.

**Acceptance criteria:** Players understand which tricks they completed, when their points become confirmed and why pending points were lost.

The game should already have an enjoyable high-score loop at the end of this phase.

---

## Phase 7 — Character articulation and physics experimentation

**Objective:** Replace the placeholder with a compelling human character.

Experiment with:

- Articulated character rigs.
- Semi-realistic body proportions.
- Swinging poses.
- Tuck and layout poses.
- Procedural limb reactions.
- Recovery poses.
- Passive ragdoll reactions.
- Active ragdoll behavior.
- Appropriate collision representations.
- Body-related catch quality.

Compare alternatives rather than immediately committing to the most physically realistic implementation.

Preserve a playable baseline while experimenting.

**Acceptance criteria:** The character looks and moves convincingly without compromising control responsiveness or previously established gameplay physics.

---

## Phase 8 — Collectibles and permanent progression

**Objective:** Establish meaningful progression across endless runs.

Implement:

- Generic collectible entities.
- Procedural collectible placement.
- Pickup feedback.
- Persistent collectible balance or lifetime count.
- Trick catalogue.
- Trick unlock requirements.
- Three-trick loadouts.
- Theme unlock requirements.
- Local save data.
- Basic progression interfaces.

Decide through playtesting:

- What collectibles represent.
- Whether collectibles must be banked.
- Whether progression uses spending or milestones.
- How quickly content should unlock.

**Acceptance criteria:** Collecting items creates interesting gameplay decisions and meaningful long-term goals without distracting from the core swinging experience.

---

## Phase 9 — Art direction, audio, themes and game feel

**Objective:** Transform the functional prototype into an aesthetically satisfying game.

Implement:

- Finalized initial art direction.
- Polished character assets.
- Background environments.
- Initial visual themes.
- Improved camera tracking.
- Motion effects.
- Rope effects.
- Sound effects.
- Velocity-dependent audio.
- Haptic feedback.
- Polished score and combo feedback.
- Collectible effects.
- Improved UI.
- Restart transitions.

**Acceptance criteria:** Swinging and performing tricks feel satisfying even without high scores or progression rewards.

---

## Phase 10 — Application features and gameplay balancing

**Objective:** Build a complete, coherent Android game around the established gameplay.

Implement:

- Main menu.
- Endless gameplay entry point.
- Personal-best display.
- Run results.
- Trick equipment interface.
- Theme selection.
- Settings.
- Audio and haptic controls.
- Pause and resume.
- Android application lifecycle handling.
- First-time tutorial or contextual onboarding.

Refine:

- Physics parameters.
- Hook speed and maximum range.
- Anchor selection.
- Procedural generation.
- Catch behavior.
- Difficulty progression.
- Trick scoring.
- Collectible placement.
- Unlock requirements.

Do not implement campaign levels.

**Acceptance criteria:** A new player can understand the game, complete multiple runs, improve their performance and unlock content without external instructions.

---

## Phase 11 — Android optimization, testing and release

**Objective:** Prepare the endless game for potential public distribution.

Tasks:

- Test on different Android devices and aspect ratios.
- Profile rendering and physics performance.
- Test long-running sessions.
- Investigate battery consumption and thermal behavior.
- Resolve touch input edge cases.
- Test interruptions and application lifecycle behavior.
- Test save-data reliability.
- Improve accessibility and usability.
- Fix bugs.
- Verify asset licensing.
- Finalize launcher icons and branding.
- Establish a permanent application ID.
- Configure release signing securely.
- Generate an Android App Bundle.
- Verify current Google Play requirements.
- Prepare store listing materials.
- Conduct external playtesting.
- Decide whether to publish.

iOS is explicitly outside the current project scope.

Online leaderboards are optional and should be considered only after the offline experience is established.

---

## Phase 12 — Potential future expansion

This phase is conditional on the quality and success of the original game.

Possible features:

- Rename the endless mode to Freeplay.
- Introduce a handcrafted campaign.
- Add challenge-based levels.
- Introduce specialized anchor mechanics.
- Expand trick and theme catalogues.
- Consider online leaderboards.
- Explore additional platforms.

Do not begin designing infrastructure for this phase unless the developer explicitly approves its implementation.

---

