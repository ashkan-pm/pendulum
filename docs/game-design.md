# PENDULUM
## Game Design Document & Technical Development Roadmap

**Version:** 0.2  
**Date:** November 27, 2026  
**Status:** Initial development  
**Current milestone:** Phase 1 — Development environment and project initialization

---

# 1. Project overview

**Project name:** Pendulum  
**Project directory:** `~/localhost/pendulum`  
**Genre:** Endless physics-based arcade stunt game  
**Perspective:** Side-view 2D  
**Target platform:** Android  
**Orientation:** Landscape  
**Game engine:** Godot 4, stable, standard non-.NET edition  
**Programming language:** Statically typed GDScript  
**Version control:** Git  
**Development approach:** Iterative, prototype-first, AI-assisted

The developer is an experienced software engineer with a front-end engineering background but is new to game development.

ChatGPT assists with game design, technical decisions, development planning, artistic direction and generating implementation instructions.

Codex operates on the developer's local computer and is responsible for implementing, testing and documenting the project.

The project serves two purposes:

- Create an enjoyable, polished and potentially commercially viable Android game.
- Learn fundamental game development principles through practical implementation.

The developer's long-term ambition is to create unconventional narrative-driven 3D games inspired by experiences such as The Stanley Parable and Before Your Eyes.

Pendulum is deliberately smaller in scope and is intended to establish foundational game development skills while still being a worthwhile standalone game.

---

# 2. Game concept

Pendulum is an endless, side-view, physics-based arcade game in which a human character traverses a procedurally generated environment by swinging between overhead anchor points using a grappling rope.

Players build momentum through swings, release the rope to launch themselves into the air, perform tricks, and attempt to catch another anchor before crashing.

The character must remain airborne throughout active gameplay. Touching the ground results in failure.

There is no finish line. The objective is to survive, perform increasingly impressive tricks, collect items and achieve the highest possible score.

Primary inspirations:

- **Backflip Madness:** Simple controls, physics-driven movement, aerial acrobatics and a high skill ceiling.
- **Dunk Shot:** Endless gameplay, procedurally arranged opportunities, high-score chasing, collectibles and straightforward progression.

Pendulum should develop its own mechanical and visual identity rather than directly reproduce either game.

The main sources of enjoyment are:

- Momentum-based movement.
- Satisfying swinging physics.
- Precise release and attachment timing.
- Aerial acrobatics.
- Risk versus reward.
- Increasingly ambitious trick combinations.
- Near-death recoveries.
- Collecting items during dangerous maneuvers.
- Beating personal high scores.
- Unlocking new tricks and themes.
- Emergent gameplay arising from simple mechanics.

A beginner should be able to survive by cautiously swinging between consecutive anchors without performing any tricks.

An experienced player should be able to skip multiple anchors, build substantial momentum, perform spectacular combinations and execute last-second catches.

The difficulty should come from mastering physics, not from mastering complicated controls.

---

# 3. Game modes and scope

## 3.1 Initial game mode

Pendulum initially has only one game mode: endless procedural gameplay.

There are:

- No handcrafted levels.
- No level selection.
- No finish lines.
- No campaign.
- No narrative requirements.
- No predetermined sequence of challenges.

Each run continues until the player crashes.

The player's objective is to achieve a high score while collecting items that contribute to permanent progression.

The initial version should present this simply as the main game mode. There is no need to call it Freeplay yet.

## 3.2 Potential future expansion

If the endless game proves successful and enjoyable, it may become a dedicated mode called **Freeplay**.

A future campaign could introduce:

- Handcrafted levels.
- Specific challenges.
- Trick requirements.
- Timed objectives.
- Unique environmental obstacles.
- Specialized anchor arrangements.
- Progressively difficult traversal puzzles.

None of these are part of the current development scope.

Avoid building an elaborate level or campaign architecture in anticipation of a feature that may never be developed.

Keep the core gameplay sufficiently independent from procedural generation that handcrafted environments could be introduced later without rewriting the player mechanics.

---

# 4. Core design principles

- Gameplay takes priority over graphics.
- Physics should feel consistent, predictable and learnable.
- Prefer emergent gameplay over predetermined outcomes.
- The player should understand why they failed.
- Restarting should be nearly instantaneous.
- Tricks are optional for survival but important for maximizing scores.
- The character never intentionally lands on the ground.
- Avoid additional punishment when physics already provides natural consequences.
- Avoid unnecessary UI and complicated gesture systems.
- Procedural generation must be fair rather than merely random.
- Do not prematurely optimize or overengineer.
- Validate mechanics through actual playtesting on Android.
- Do not sacrifice responsiveness for physical realism.
- Progression should complement enjoyable gameplay rather than compensate for its absence.
- Keep uncertain mechanics configurable and easy to experiment with.

The central design philosophy is:

**Easy to learn. Difficult to master. Satisfying even without external rewards.**

---

# 5. Core gameplay loop

1. Swing from an anchor.
2. Build or preserve momentum.
3. Release the rope at an appropriate point in the swing.
4. Fly through the air under gravity.
5. Optionally perform one or more aerial tricks.
6. Optionally collect nearby items.
7. Release the trick trigger to stop performing tricks.
8. Fire the grappling rope toward another anchor.
9. Wait for the hook to reach the anchor while continuing to move through the air.
10. Successfully attach and recover into another swing.
11. Bank pending trick points and applicable bonuses.
12. Continue into newly generated sections of the environment.
13. Repeat until failure.
14. Review the score and progression earned.
15. Restart and attempt to beat the previous score.

Momentum is a central gameplay resource.

Good decisions preserve or increase it. Poor decisions reduce it. Greater momentum creates opportunities for longer jumps, skipped anchors, more difficult tricks and higher scores.

---

# 6. Player controls

The game uses a landscape, two-thumb control scheme.

There are two primary triggers and three smaller trick-selection buttons.

## 6.1 Rope trigger

A large button positioned near the bottom-left corner.

**Press:**

- Lock the currently highlighted eligible anchor.
- Fire a grappling hook toward that anchor.

**Hold:**

- Maintain the attachment attempt.
- Remain connected once the hook successfully reaches the anchor.

**Release:**

- Detach the rope.
- Preserve the character's existing velocity.
- Launch the character into free flight.

Provisional behavior: releasing the trigger before the hook reaches its target cancels the attachment attempt.

This behavior should be validated through playtesting.

## 6.2 Trick trigger

A large button positioned near the bottom-right corner.

**Press:**

- Initiate the currently selected trick.

**Hold:**

- Maintain the trick's pose or rotation behavior.

**Release:**

- Stop actively performing the trick.
- Begin transitioning toward a neutral, catch-ready posture.
- Immediately make the rope trigger available.

Releasing the trick trigger should not instantly reset the character's physical rotation or orientation.

The exact relationship between trigger duration, angular momentum and body posture is experimental.

## 6.3 Trick selector

A small row of three selectable trick icons immediately above the trick trigger.

Initial prototype tricks:

- Backflip.
- Frontflip.
- Layout flip.

The selected trick persists until explicitly changed.

The selected trick's icon should appear inside the main trick trigger.

Requirements:

- Fixed button positions throughout gameplay.
- Distinct, recognizable icons.
- Clear visual indication of the selected trick.
- Selection possible while swinging or flying.
- Changing selection must not interrupt an active trick.
- A newly selected trick becomes active on the next trick-trigger press.
- Subtle haptic confirmation, if enabled.

Eventually, players can equip three tricks from a larger collection of unlocked tricks before starting a run.

The controls must remain consistent regardless of how many tricks are available.

Do not implement trick unlocking or loadout customization in the initial prototype.

Gesture-based tricks have been considered and rejected for the initial version.

---

# 7. Player states and input restrictions

Use a small, explicit gameplay state machine when the mechanics require it.

Conceptual states:

- SWINGING
- FREE_FLIGHT
- PERFORMING_TRICK
- RECOVERING
- HOOK_IN_FLIGHT
- CRASHED

These names describe gameplay behavior. The exact implementation may be refined during development.

| State | Rope input | Trick input |
|---|---|---|
| Swinging | Hold or release | Disabled |
| Free flight | Available | Available |
| Performing trick | Disabled | Hold or release |
| Recovering | Available | Available |
| Hook in flight | Hold or cancel | Disabled |
| Crashed | Disabled | Disabled |

The trick selector remains available during all active gameplay states.

## Critical design decisions

- The player cannot fire the rope while holding the trick trigger.
- The player cannot initiate a trick while attached to a rope.
- The player cannot initiate a trick while a hook is travelling.
- Releasing the trick trigger immediately enables rope firing, even if the body has not completely recovered its posture.
- Rope presses made during tricks must not be queued or automatically executed afterward.
- A deliberate new rope press is required after releasing the trick trigger.
- Simultaneous inputs must produce consistent and predictable behavior.
- Touch ownership must be tracked correctly so that one thumb does not accidentally release or override the other thumb's action.

This creates a deliberate trade-off between performing tricks for longer and leaving enough time to catch another anchor.

For development convenience, provide equivalent desktop keyboard controls.

Android touch controls remain the authoritative gameplay experience.

---

# 8. Swinging physics

Implement satisfying pendulum-like motion.

Requirements:

- Gravity affects the player continuously.
- A rope constrains the player's maximum distance from its anchor.
- The rope should pull but not push the player.
- Slack rope behavior may be introduced if beneficial.
- Releasing the rope preserves existing linear velocity.
- Rope attachment should not arbitrarily teleport the player.
- Swinging must not introduce uncontrolled artificial energy.
- Physics calculations must run at a consistent physics timestep.
- Movement and collision detection must remain stable at high speeds.

The provisional rope length is determined by the distance between the anchor and the character when attachment occurs.

Longer ropes can allow deeper swings and greater gravitational acceleration over the available descent, but they do not automatically grant a speed boost.

Deeper swings also reduce clearance from the ground, creating additional risk.

Start with physically plausible mechanics. Introduce deliberate arcade-style adjustments where they improve gameplay.

Purely passive physics will not necessarily allow a player to sustain movement indefinitely. Some form of controlled energy replenishment, favorable anchor placement, swing assistance or another arcade adjustment may eventually be needed.

Do not decide this prematurely. Test how momentum evolves over extended runs before introducing assistance.

The implementation of the rope constraint is a Phase 2 technical decision.

Consider a lightweight custom constraint against Godot's available joint-based approaches.

Do not implement expensive rope-segment simulation merely for visual realism.

---

# 9. Anchor selection

Anchor selection should be automatic and intelligent.

The player must not need to tap individual anchors.

When eligible anchors are available, the game should continuously identify the most appropriate candidate based on factors such as:

- Distance from the character.
- Maximum rope range.
- Current direction of travel.
- Current velocity.
- Predicted trajectory.
- Expected hook travel time.
- Whether the anchor is ahead of the player.
- Expected usefulness of the resulting swing.

The selected anchor should be clearly highlighted before the player fires.

Introduce hysteresis or a similar selection-stability mechanism to prevent rapid switching between similarly ranked anchors.

Once the rope is fired, the target anchor becomes locked for that attachment attempt.

Players should be able to skip anchors simply by delaying rope firing until a more distant anchor becomes eligible and highlighted.

Automatic selection must feel predictable. It should not play the game on the player's behalf or guarantee successful catches.

The exact selection formula, weights and range restrictions must remain configurable.

Start with a simple ranking algorithm. Add trajectory prediction and more sophisticated evaluation only when the simpler approach proves insufficient.

An optional manual aiming override may be considered later, but it is not part of the initial scope.

---

# 10. Procedural anchor generation

Procedural generation is a fundamental part of Pendulum, not an optional secondary mode.

The world should extend indefinitely in the primary direction of travel.

## 10.1 Initial generation

The first implementation should be deliberately simple.

Generate anchors with randomized:

- Horizontal distance from the preceding anchor.
- Vertical position.
- Relative height changes.
- Local spatial arrangement.

Use configurable minimum and maximum values.

The goal is to create enough variation that consecutive runs do not feel identical.

Do not initially implement:

- Biomes.
- Complex generation grammars.
- Elaborate environmental obstacles.
- Multiple procedural algorithms.
- Adaptive difficulty powered by machine learning.
- Complex handcrafted procedural chunks.

## 10.2 Fairness

Randomness must not routinely produce unavoidable failures.

Generation should respect practical traversal constraints, including:

- Maximum hook range.
- Reasonable height differences.
- Available ground clearance.
- Expected movement speeds.
- Enough time to anticipate the next anchor.

Initially use conservative generation bounds.

As the movement mechanics mature, implement lightweight reachability checks if necessary.

A basic safe route should exist under reasonable player behavior, while stronger players can exploit more difficult opportunities.

Do not generate anchors exclusively around the player's instantaneous trajectory in a way that visibly rescues them from mistakes.

## 10.3 World generation lifecycle

Generate anchors sufficiently far ahead of the player to support high-speed traversal and camera look-ahead.

Remove or recycle anchors that are no longer relevant.

Never remove:

- An attached anchor.
- A locked hook target.
- An anchor still required for gameplay or relevant recovery checks.

Prevent uncontrolled growth in:

- Scene nodes.
- Memory usage.
- Collision bodies.
- Rendering workload.

Use object pooling only if profiling demonstrates a need.

Consider floating-point precision and world-origin management if genuinely long runs expose problems.

## 10.4 Reproducibility

Use seeded randomness.

Ordinary gameplay can generate a different seed for each run.

Development builds should allow a fixed seed to reproduce:

- Difficult anchor arrangements.
- Generation bugs.
- Physics edge cases.
- Unfair sequences.

Record relevant generation seeds in debugging information.

## 10.5 Future possibilities

Once the basic generator works, consider:

- Recognizable anchor patterns.
- Alternating safe and risky paths.
- More pronounced height changes.
- Special anchor types.
- Environmental hazards.
- Progressively increasing difficulty.
- Collectible placements that encourage dangerous maneuvers.

These are future experiments, not requirements for the first procedural prototype.

---

# 11. Grappling hook travel time

Rope attachment is not instantaneous.

When the player presses the rope trigger:

1. Lock the selected anchor.
2. Launch the grappling hook.
3. Visually extend the rope toward the anchor.
4. Continue simulating the character's free-flight movement.
5. Attach only when the hook reaches the anchor.

The hook should have a consistent, configurable travel speed in world units.

The farther away the anchor is at firing time, the longer the hook takes to arrive.

The player's movement during hook travel must remain physically meaningful.

If the character touches the ground before the hook connects or before they successfully recover, the run fails.

Firing the hook is not a guarantee of survival.

The maximum rope length and attachment eligibility rules must be defined consistently, including cases where the player moves farther away during hook travel.

Avoid surprising the player with apparently valid targets that are mechanically impossible to attach to.

This mechanic creates a learnable timing challenge and enables last-second recoveries.

Do not implement a fully simulated physical rope projectile unless the simpler implementation proves insufficient.

---

# 12. Catch quality and momentum preservation

Not every successful rope attachment should be equally effective.

A good catch should preserve momentum. A poor catch may significantly reduce it.

Start by allowing this difference to emerge naturally from the geometry of the incoming velocity relative to the rope.

When a rope becomes taut, outward radial velocity is constrained while tangential velocity is preserved as much as possible.

Movement toward the anchor should not be unnecessarily removed by a tension-only rope.

Additional body-related factors may eventually influence catch quality:

- Character orientation.
- Angular velocity.
- Recovery posture.
- Arm positioning.
- How abruptly rope tension is applied.
- Smoothness of the transition from a trick into a swinging pose.

**The developer has not finalized how these additional factors should work.**

The initial implementation should use reasonable, technically straightforward defaults.

Treat posture-related velocity changes as an experimental mechanic rather than an established requirement.

Expose relevant parameters for tuning and make it possible to disable additional posture-related penalties.

Do not artificially increase speed simply because a catch is classified as good.

**There must be no score deduction for a poor but successful catch.**

Loss of momentum is sufficient punishment because it reduces the player's ability to perform subsequent tricks and recover from future jumps.

If playtesting demonstrates that natural momentum loss already creates enough depth, additional catch penalties may be unnecessary.

---

# 13. Aerial tricks

Tricks should interact meaningfully with the character's rotation and body posture rather than merely play predetermined animations.

Initial prototype tricks:

## Backflip

Backward rotation with a tucked body posture.

## Frontflip

Forward rotation with a tucked body posture.

## Layout flip

Rotation with an extended body posture, generally resulting in slower rotation and requiring more airtime.

The initial rotation direction for the layout flip should be chosen consistently and may be refined later.

Holding the trick trigger maintains the selected trick's behavior.

Releasing the trigger stops actively performing the trick and begins posture recovery.

A trick may produce multiple full rotations depending on airtime and rotation speed.

Future trick possibilities:

- Pike flip.
- Split.
- Star pose.
- Different body grabs.
- Combined poses and rotations.
- More complex acrobatic sequences.

Each trick can eventually have configurable properties:

- Rotation direction.
- Rotation initiation strength.
- Angular acceleration.
- Maximum rotation speed.
- Body pose.
- Transition speed.
- Completion conditions.
- Base score.
- Additional rotation rewards.
- Unlock requirements.

The initial physics may use arcade-style angular control instead of attempting a perfectly realistic biomechanics simulation.

Avoid unlimited angular acceleration from repeatedly pressing trick buttons.

Tricks should not independently grant arbitrary linear velocity.

The final implementation of tricks, body articulation and rotation is not settled.

Use the simplest approach that produces something enjoyable and testable.

---

# 14. Trick recognition and scoring

The scoring system distinguishes between confirmed and pending points.

## 14.1 Pending points

Completing a trick during free flight adds to the pending combo.

Track cumulative rotation without angle-wrap discontinuities.

A completed full rotation should be recognized as a flip, subject to the relevant trick's completion conditions.

Recognize multiple rotations and eventually combinations of different tricks.

Partial or oscillating rotations must not accidentally count as complete flips.

Changing the selected trick must not retroactively change the identity or value of a trick already being performed.

## 14.2 Confirmed points

Pending points become confirmed only after the player successfully catches an anchor and recovers into a valid swing.

A trick is not considered landed merely because its animation or rotation has completed.

A rope connection alone is also insufficient if the player subsequently crashes before recovering.

A successful rope recovery is Pendulum's equivalent of landing a skateboard or BMX trick.

The exact successful recovery criteria should be established experimentally.

Potential criteria include:

- Remaining connected for a short period.
- Establishing stable swinging motion.
- Surviving the transition without touching the ground.
- Successfully escaping dangerous ground proximity.

Avoid making the recovery requirement longer or more complicated than necessary.

## 14.3 Failure

If the player crashes before successfully recovering:

- Pending combo points are discarded.
- Previously confirmed points are not retroactively deducted.
- The run ends.
- The final confirmed score is recorded.

## 14.4 Other scoring opportunities

Potential score sources include:

- Forward distance travelled.
- Unique anchors traversed.
- Completed tricks.
- Multiple completed rotations.
- Trick variety.
- Skipped anchors.
- Long airtime.
- Close-call recoveries.

A basic source of score independent of tricks is desirable so that beginners still have a measurable objective.

Start with a simple scoring system. Determine the exact relationship between traversal and tricks through playtesting.

Prevent obvious exploits such as repeatedly collecting traversal points from the same anchor or oscillating in place indefinitely.

## 14.5 High scores

Initially store personal high scores locally.

Display:

- Current confirmed score.
- Pending trick points.
- Previous personal best.
- Final run score.
- New personal-best feedback.

Online leaderboards may be considered later.

Do not introduce a backend, account system or online services during the initial development phases.

---

# 15. Close-call mechanic

Players should be rewarded for narrowly avoiding a crash.

The preferred metric is minimum ground clearance during the attachment and recovery sequence, rather than simply how late the rope trigger was pressed.

A player who comes extremely close to the ground and successfully swings away should receive a bonus.

The bonus must only be granted after a successful recovery.

Requirements:

- Measure clearance using the relevant character collision representation.
- Prevent repeated bonus awards for the same recovery.
- Do not reward simply remaining near the ground.
- Ensure the player actually escapes the dangerous situation.
- Keep thresholds configurable.

Potential feedback:

- Distinctive sound.
- Haptic pulse.
- On-screen bonus indicator.
- Subtle camera or visual effect.

Slow-motion effects are optional and must not interfere with predictable timing.

Exact thresholds and point values remain undecided.

---

# 16. Collectibles

The endless environment should eventually contain collectible items.

Stars are a possible representation, but the final identity of these collectibles has not been decided.

Use a generic collectible implementation rather than embedding star-specific assumptions throughout the codebase.

Collectibles serve as a separate progression resource from the high score.

## 16.1 Gameplay purpose

Collectibles should encourage players to:

- Explore different trajectories.
- Take calculated risks.
- Skip anchors.
- Perform deeper swings.
- Approach otherwise unnecessary areas of the environment.

Some collectibles should be easily accessible. Others may require skilled movement.

Collectibles should not routinely require players to perform impossible or suicidal maneuvers.

## 16.2 Generation

Collectible placement should eventually integrate with procedural anchor generation.

Initially use simple, conservative placement rules.

Avoid complex trajectory-based collectible placement until the movement mechanics are established.

## 16.3 Persistence

The current provisional design is that collected items contribute to a permanent progression balance.

Whether items are immediately secured or must be banked through successful recovery remains undecided.

This decision should be made through playtesting.

Collectibles and score must remain separate concepts.

Losing pending trick points must not automatically imply losing collected progression items.

---

# 17. Progression and unlockable content

Pendulum should eventually provide permanent progression across runs.

Players can accumulate collectibles to unlock:

- New tricks.
- New visual themes.

Do not introduce real-money purchases by default.

## 17.1 Trick progression

Players begin with a small set of basic tricks.

Additional tricks become available through collecting progression items.

Potential examples:

- Pike flips.
- Extended-body rotations.
- Special poses.
- Grabs.
- More demanding acrobatic techniques.

The final starter trick selection may differ from the three tricks used in the technical prototype.

Players can eventually equip three unlocked tricks before starting a run.

The gameplay controls remain unchanged.

New tricks should ideally introduce different risk-reward opportunities rather than simply provide larger scores for identical actions.

Avoid making progression necessary for basic survival.

## 17.2 Themes

Themes allow players to change the visual identity of the game.

Possible themes include:

- Atmospheric landscapes.
- Neon environments.
- Monochromatic environments.
- Urban environments.
- Abstract geometric environments.
- Natural landscapes.

These are examples, not finalized art directions.

Themes should generally be cosmetic.

They may affect:

- Backgrounds.
- Color palettes.
- Anchor appearance.
- Rope appearance.
- Character presentation.
- Particles.
- Ambient audio.
- Interface styling.

Themes should not alter the physics, visibility requirements or mechanical difficulty unless explicitly designed as a separate future feature.

## 17.3 Progression economy

The exact progression model remains undecided.

Possible approaches include:

- Spending collected items to unlock content.
- Unlocking content after reaching lifetime collection milestones.
- A combination of both.

Do not commit to a complex currency system prematurely.

The initial implementation should support local persistence of the player's progress.

No cloud synchronization, accounts or backend are required.

---

# 18. Character design and ragdoll physics

The eventual character should be a visually appealing, semi-realistic, articulated human figure rather than a permanent stick figure or geometric placeholder.

The character should have convincing movement and recognizable human proportions.

However, the developer has not finalized the character physics architecture.

The following approaches are all valid candidates:

- Skeletal animation.
- Procedural animation.
- Passive ragdoll physics.
- Active ragdoll physics.
- A hybrid implementation.

## Recommended experimental progression

1. Use a simple geometric physics body.
2. Implement reliable swinging and collision behavior.
3. Add a visible orientation and basic rotation.
4. Introduce procedural body poses.
5. Replace the placeholder with an articulated human character.
6. Add physically reactive limb movement.
7. Experiment with ragdoll crashes.
8. Evaluate whether active ragdoll mechanics improve gameplay.

The preferred provisional architecture is hybrid:

- A primary physics body controls reliable movement.
- An articulated visual rig handles poses and animation.
- Selected parts react procedurally to forces and momentum.
- Full ragdoll simulation may be activated during crashes.

This is a starting hypothesis, not a binding architectural decision.

The eventual character may include approximately 12–15 articulated segments, depending on art direction and technical needs.

Do not commit to a fully simulated active ragdoll until a dedicated prototype establishes that it improves the game.

Do not spend substantial development time on realistic biomechanics before the basic movement is enjoyable.

Maintain a reasonable correspondence between visible body parts and gameplay collisions so that the player understands why a crash occurred.

---

# 19. Camera and presentation

The game uses a side-view 2D camera.

Initial movement is expected to progress predominantly horizontally.

Camera requirements:

- Smooth player tracking.
- Look-ahead based on direction and velocity.
- Enough visibility to anticipate upcoming anchors.
- Clear visibility of dangerous ground proximity.
- Support for fast traversal.
- Dynamic zoom if it improves high-speed gameplay.
- No excessive shaking or disorienting movement.

The camera must not hide information needed to make timely decisions.

The HUD should remain stable and readable regardless of camera movement.

Support different Android aspect ratios and display cutouts.

The final art direction is undecided.

Do not finalize art direction during the technical prototype.

A simple but visually coherent debug environment is sufficient initially.

---

# 20. Game feel

Game feel is a major project priority.

Later development should investigate:

- Rope tension effects.
- Subtle rope vibration.
- Velocity-dependent wind effects.
- Character motion trails.
- Particles during attachment and detachment.
- Responsive sound effects.
- Haptic feedback.
- Subtle camera movement.
- Combo feedback.
- Satisfying close-call effects.
- Collectible pickup effects.
- Personal-best feedback.
- Fast and seamless restart transitions.

Every effect should serve a gameplay or aesthetic purpose.

Avoid unnecessary visual clutter.

The game should eventually feel satisfying even when the player is not attempting a high score or collecting progression items.

## Asset creation

Codex may assist with:

- SVG assets.
- Procedural textures.
- Simple character illustrations.
- Shaders.
- Particle effects.
- Procedural animation.
- Synthesized WAV sound effects.
- Asset-processing scripts.

Dedicated image generation or external tools may be used when appropriate.

Possible external resources include Kenney, Blender, Audacity, Jfxr and properly licensed game asset libraries.

Do not purchase assets or subscribe to paid services without explicit approval.

Record asset sources, licenses and generation provenance.

---

# 21. Technical development principles

- Use standard Godot 4 with statically typed GDScript.
- Prefer the Compatibility renderer initially for a lightweight 2D Android game.
- Use Godot-native features where appropriate.
- Separate simulation logic from presentation where practical.
- Use the physics timestep for movement and constraints.
- Make gameplay tuning parameters editable through the Godot inspector.
- Use reusable scenes when genuine reuse exists.
- Use signals where they simplify communication.
- Use custom Godot resources for data-driven trick definitions and themes when appropriate.
- Keep state ownership clear.
- Keep functions and scripts focused.
- Avoid premature design patterns, dependency injection systems and elaborate framework abstractions.
- Do not add third-party dependencies without a concrete reason.
- Keep generated assets and source assets organized.
- Record asset provenance and licensing.
- Use Git throughout development.
- Never commit secrets, signing credentials or machine-specific caches.
- Keep the implementation understandable to a developer learning Godot.

Prefer snake_case for GDScript variables, functions and filenames, and PascalCase for class names.

The repository directory must remain `~/localhost/pendulum`.

## Development workflow

Implement one phase at a time.

For each phase:

1. Review the existing project and documentation.
2. Understand the purpose and acceptance criteria of the current phase.
3. Implement the smallest useful version.
4. Test the implementation.
5. Document technical decisions and uncertainties.
6. Produce an Android build when appropriate.
7. Allow the developer to playtest.
8. Incorporate feedback before proceeding.

Do not automatically move on to subsequent phases.

Avoid treating this document as an immutable specification.

The developer and ChatGPT will refine individual mechanics after observing actual gameplay.

---

# 23. Established decisions versus open questions

The following decisions should be respected unless the developer explicitly changes them:

- Pendulum is an Android-first, landscape, side-view 2D game.
- The initial game is endless.
- Anchors are procedurally generated.
- The player never intentionally touches the ground.
- Ground contact ends the run.
- Rope targeting is automatic.
- The selected anchor is highlighted before firing.
- The grappling hook takes time to reach its target.
- Momentum is central to gameplay.
- The player can skip anchors.
- There are separate rope and trick triggers.
- Tricks are selected using buttons above the trick trigger.
- Gesture-based tricks are excluded initially.
- Rope firing is forbidden while performing a trick.
- Tricks cannot begin while attached or while a hook is travelling.
- Releasing the trick trigger immediately enables rope firing.
- Completed trick points must be secured through successful recovery.
- Poor successful catches must not deduct score.
- Close-call recoveries are rewarded.
- Players compete for high scores.
- Collectibles contribute to unlocking tricks and themes.
- Handcrafted campaign levels are outside the initial scope.

The following questions remain open:

- Exact rope constraint implementation.
- Gravity and physics parameters.
- Whether swing assistance is necessary.
- Hook travel speed.
- Maximum rope length.
- Anchor selection weights.
- Exact procedural generation bounds.
- Whether rope elasticity improves gameplay.
- Whether body orientation should affect catch momentum.
- How smooth or difficult trick-to-swing transitions should be.
- Ragdoll architecture.
- Character art direction.
- Exact trick catalogue.
- Trick scoring formulas.
- Successful recovery criteria.
- Collectible identity.
- Collectible banking rules.
- Progression economy.
- Difficulty progression.
- Final themes.
- Final application ID.
- Eventual monetization, if any.

For open questions, use reasonable provisional decisions, expose important tuning parameters and document the reasoning.

Do not repeatedly interrupt development to ask about minor reversible decisions.

Consult the developer when a decision is expensive to reverse, significantly changes the game concept, requires payment or creates important security or system-level consequences.

---

