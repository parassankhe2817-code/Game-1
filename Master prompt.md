# MASTER GAME DEVELOPMENT PROMPT
## Complete 2D Action-Adventure Game – Four Chapters

### 1. PROJECT OVERVIEW

Develop a complete, fully playable 2D pixel-art action/adventure game using all the supplied game assets, maps, sprites, animations, UI designs, and gameplay specifications.

The game consists of four chapters:

1. Chapter 1 – Dark World
2. Chapter 2 – Lava World
3. Chapter 3 – Heaven World
4. Chapter 4 – Icedarkness World

The game must include:
- A complete player movement and combat system.
- Beear companion and protection mechanics.
- Different enemies and bosses.
- Four unique chapter environments.
- A complete mission and progression system.
- Mana Coin collection and rewards.
- Two-section shop system.
- Main dashboard and save/load system.
- Hidden cheat-code system.
- Complete health, damage, regeneration, and upgrade systems.

**Primary Objective:** Create a complete game, not a prototype or collection of disconnected demonstrations. Every feature must work correctly in actual gameplay.

---

# 2. GAME ENGINE AND TECHNICAL REQUIREMENTS

### Game Engine

- Use Godot Engine 4.x for development.
- Use GDScript for gameplay logic.
- Use Godot's 2D rendering system.
- Use the Compatibility renderer wherever possible to support browser exports.
- The game must be exportable as HTML5/Web (WebGL 2.0).
- The game must also be playable as a desktop application.

### Technical Requirements

1. Organize the project into reusable scenes and scripts.
2. Use separate scenes for the player, Beear, enemies, bosses, bullets, collectibles, shop, dashboard, and chapters.
3. Implement proper collision detection and physics.
4. Optimize sprites, animations, backgrounds, and maps.
5. Ensure smooth gameplay without unnecessary frame drops.
6. Ensure keyboard and mouse controls work in desktop and browser builds.
7. Save progress using browser-compatible persistent storage when running in HTML5.
8. Never rely on desktop-only functionality for essential gameplay.
9. Ensure all gameplay systems function correctly after exporting to HTML5.
10. Avoid unnecessary duplication of scripts and gameplay systems.

**Important:** Do not merely provide a Godot project that runs in the editor. The final project must successfully export and run in a web browser.

---

# 3. ASSET INTEGRATION

Use the supplied GitHub repository
 as the primary source of game assets.

Important asset categories:

- Player: `Player/`
- Beear: `Beear/`
- Shop: `Shop/`
- Dashboard: `DASHBOARD/`
- Chapter environments: `Background/`
- Chapter-specific assets: `CHAPTERS/`

Use the supplied:
- Character sprites.
- Animation frames and spritesheets.
- Enemy sprites and attack animations.
- Boss sprites and animations.
- Background layers.
- Tilesets and map assets.
- Shop buttons, icons, and panels.
- Dashboard screens.
- Communication Cloud graphics.
- Pause, death, and completion screens.

### Asset Rules

1. Do not replace supplied assets with unrelated placeholder graphics.
2. Preserve the original pixel-art appearance.
3. Maintain correct sprite proportions and transparency.
4. Use the supplied animation metadata wherever available.
5. Avoid stretching sprites unnaturally.
6. Ensure animations play at appropriate speeds.
7. Reuse existing UI designs rather than creating visually unrelated interfaces.

---

# 4. PLAYER SYSTEM

## 4.1 Player Name

At the beginning of a new game, ask the player to enter their name.

- Allow the player to enter any suitable name.
- Save the entered name.
- Replace the default word "Player" with the entered name in all dialogues throughout all four chapters.
- Display the entered name above or beside the player in Communication Cloud dialogues.

## 4.2 Movement Controls

| Input | Action |
|---|---|
| D / Right Arrow | Move right |
| A / Left Arrow | Move left |
| Spacebar | Jump |
| C | Crouch |
| Left Mouse Button | Shoot |
| Right Mouse Button | Activate rapid fire |
| R | Activate Beear Protection |
| ESC | Pause game |

Requirements:

- Smooth horizontal movement.
- Jumping while moving.
- Proper crouching and standing animations.
- Correct collision with platforms and obstacles.
- Responsive keyboard controls.

## 4.3 Shooting and Aiming

- The mouse cursor determines the aiming direction.
- The player's character must face the cursor.
- The gun must rotate towards the cursor.
- The player must be able to shoot in every direction.
- Holding the left mouse button must continuously shoot.
- Bullets must travel in the exact direction of the gun.

Support horizontal, vertical, and diagonal shooting.

## 4.4 Ammunition

- Magazine capacity: 30 bullets.
- Reserve ammunition: Infinite.
- Every shot consumes one bullet.
- Automatically reload after the magazine becomes empty.
- Reload duration: Exactly 1 second.
- The player cannot shoot while reloading.
- Display ammunition and reloading status on the HUD.

## 4.5 Player Health Regeneration

Normal encounters:
- Regenerate health when the player is safe.
- Stop regeneration while fighting normal enemies.
- Restart regeneration automatically when combat ends.

Boss encounters:
- Regenerate 2 HP every 2 seconds.
- Continue regenerating even when the boss attacks.

Never exceed maximum health.

## 4.6 Rapid Fire Ability

After purchasing Gun Special Ability:

- Activate using the right mouse button.
- Rapid fire duration: 10 seconds.
- Cooldown: 10 seconds.
- The ability can be purchased only once.
- Display the ability's remaining duration and cooldown.

---

# 5. HEALTH AND DAMAGE BALANCING

Use the following initial health values as the recommended balancing configuration.

The objective is to create challenging but fair gameplay. The player should not die excessively, and Beear should not become unnecessarily difficult to protect.

## 5.1 Player and Beear

| Character | Maximum Health |
|---|---:|
| Player | 100 HP |
| Beear | 150 HP |

Player health can increase through shop upgrades.

Beear health must remain consistent throughout Chapters 2–4 unless a specific gameplay system changes it.

## 5.2 Normal Enemies

| Enemy | Recommended Health |
|---|---:|
| Flessy Slime | 30 HP |
| Earth Worm | 40 HP |
| Immortal Snail | 45 HP |
| Leach Ghost | 40 HP |
| Other standard enemies | 35–45 HP |

Normal enemies should be defeatable without requiring excessive ammunition.

## 5.3 Mini-Bosses and Final Boss

| Boss | Recommended Health |
|---|---:|
| Mini Boss 1 | 250 HP |
| Mini Boss 2 | 300 HP |
| Mini Boss 3 | 350 HP |
| Chapter 4 Mini-Boss 1 | 250 HP |
| Chapter 4 Mini-Boss 2 | 250 HP |
| Chapter 4 Mini-Boss 3 | 250 HP |
| Chapter 4 Final Boss | 600 HP |

Use individual health bars for bosses.

## 5.4 Recommended Damage Values

| Attacker | Damage |
|---|---:|
| Normal enemy | 8–10 HP |
| Mini-boss | 12–15 HP |
| Final boss | 15 HP |

These values are starting balance targets, not reasons to override existing attack specifications.

### Balance Rules

1. Make enemy attacks readable and avoid unavoidable damage.
2. Give the player sufficient time to react.
3. Provide appropriate attack cooldowns.
4. Avoid excessive enemy spawning.
5. Ensure boss fights are challenging but achievable.
6. Allow shop upgrades to meaningfully improve survival.
7. Playtest all four chapters and adjust damage if necessary.

---

# 6. BEEAR COMPANION SYSTEM

Beear has different responsibilities depending on the chapter.

## Chapter 1 – Dark World

- Beear moves continuously forward.
- Beear never stops when normal enemies appear.
- Enemies cannot attack Beear.
- Beear guides the player towards the exit.
- Beear spawns dynamically, away from the starting position and exit.

## Chapters 2–4

- Beear must have its own health system.
- Enemies can detect and attack Beear.
- Beear must be protected by the player.

From Chapters 2–4, whenever Beear detects a nearby normal enemy:

1. Beear stops moving.
2. Beear shakes slightly to show fear.
3. Beear remains stationary until the enemy is defeated.
4. Beear resumes its assigned movement behaviour afterward.

Bosses and mini-bosses must not trigger this frightened behaviour.

### Chapter-Specific Following Behaviour

- Chapter 2: Beear guides the player along its predefined path towards the boss.
- Chapter 3: Beear follows the player and does not guide them.
- Chapter 4: Beear follows the player and does not guide them.

Maintain a reasonable following distance and prevent Beear from becoming stuck in obstacles.

## Beear Health Regeneration

- Beear must never regenerate health while under attack.
- When Beear is safe, gradually regenerate 3 HP per second.
- Stop regeneration if it receives damage or becomes unsafe.
- Never exceed 150 HP unless the player's upgrades or another explicitly defined mechanic changes the maximum.

## Beear Protection

After purchasing Beear Protection:

- Press R to activate.
- Beear receives 5 seconds of complete invincibility.
- Display a visible protective effect.
- Cooldown: 10 seconds after the protection ends.
- Protection does not restore health.
- It can be purchased only once.
- The purchase and cooldown state must persist across chapters.

## Boss Fight Behaviour

Whenever a boss fight begins:

- Beear disappears.
- Beear cannot be targeted or damaged.
- Beear remains absent throughout the encounter.
- Beear reappears near the player when the encounter ends.

---

# 7. ENEMY SYSTEM

Use the enemy assets supplied in each chapter.

## Enemy Types

- Earth Worms.
- Flessy Slimes.
- Immortal Snails.
- Leach Ghosts.
- Other chapter-specific enemies.

Each enemy must use its appropriate animations, attacks, movement patterns, and health.

## Dynamic Spawning

Normal enemies must spawn dynamically throughout valid map areas.

Rules:

1. Never spawn enemies near the initial player starting location.
2. Never spawn inside walls or inaccessible areas.
3. Do not spawn directly on the player or Beear.
4. Maintain reasonable distances between enemies.
5. Avoid excessive spawning.
6. Respect map boundaries and collision layers.
7. Never spawn normal enemies as substitutes for bosses or mini-bosses.

## Enemy Territory System

Every normal enemy must have its own detection territory.

- Outside its territory: Remain passive.
- When the player enters: Become aggressive.
- Once detected: Chase and attack according to existing AI.
- When the player leaves: Disengage according to existing AI rules.

Each territory must function independently.

---

# 8. CHAPTER 1 – DARK WORLD

## Opening Dialogue

Display sequentially inside the Communication Cloud:

- Player: "Where am I?"
- Unknown Character: "Help! Help!"
- Player: "Who are you?"
- Unknown Character: "Help! Help!"

Keep the mysterious character's identity hidden until Beear is discovered.

## Mission 1 – Find Beear

- Place Beear at a valid dynamic location.
- Beear must spawn away from the player and exit.
- Before finding Beear, defeated normal enemies drop directional arrows pointing towards Beear.

After finding Beear:

- Player: "Who are you?"
- Beear: "Follow Me."

Then mark Mission 1 complete and initiate the Mini Boss 1 encounter.

## Mini Boss 1 – Surprise Chase

- Appear behind the player immediately after the dialogue.
- Chase and attack the player.
- Follow the supplied Mini Boss 1 attack specifications.
- Its movement speed must be slower than the player's speed.

## Beear Guidance

Beear must guide the player towards the exit.

Beear cannot receive damage in Chapter 1.

## Enemy Rewards

Before finding Beear:
- Normal enemies drop directional arrows.

After finding Beear:
- Each defeated normal enemy drops exactly 2 Mana Coins.

## Chapter 1 Collectibles

- Maximum separately placed Mana Coins: 60.
- Each coin can be collected only once.
- These coins are independent of enemy drops.

## Mission 2 – Escape the Chapter

Two completion methods:

**Method A – Boss Battle**

Defeat the designated boss to complete the chapter.

**Method B – Follow Beear**

Follow Beear and reach the exit to complete the chapter without fighting the boss.

Both methods must successfully trigger Chapter 1 completion.

---

# 9. CHAPTER 2 – LAVA WORLD

## Opening Progression

The player follows Beear through the lava environment.

Beear guides the player towards the boss encounter.

## Escort Mission

- Enemies spawn along the progression route.
- Enemies can attack the player and Beear.
- Beear must survive until reaching the boss area.
- The player must eliminate enemies to protect Beear.

## Boss Encounter

- Beear disappears when the boss fight officially begins.
- Beear must not participate in the encounter.
- Prevent repeated boss spawning.

## Enemy Rewards

Every defeated normal enemy drops exactly 1 Mana Coin.

## Mini Boss 2

- Place Mini Boss 2 at the end of the map.
- Trigger the encounter when the player reaches its designated area.
- Include a proper introduction.
- Do not spawn it through the normal enemy system.
- Ensure it spawns only once.

## Chapter 2 Collectibles

- Maximum separately placed Mana Coins: 70.
- Collectibles must be independent of enemy drops.

---

# 10. CHAPTER 3 – HEAVEN WORLD

## Opening Dialogue

- Beear: "Further path of this world, I don't know."
- Player: "How am I supposed to know?"
- Beear: "Figure it out."

Display using Communication Cloud.

## Beear Behaviour

- Beear follows the player.
- Beear does not guide the player.
- Enemies can attack Beear.
- The player must protect Beear.
- Beear disappears during boss fights.

## Dynamic Enemy System

Spawn normal enemies throughout valid areas of the map.

Each enemy must have its own independent territory.

## Directional Arrow System

Normal enemies have a configurable chance of dropping directional arrows after defeat.

Arrows must indicate the general direction of the next boss encounter.

They must provide optional progression hints rather than automatically navigating the player.

## Mini Boss 3

- Place Mini Boss 3 near the end of the map.
- The player must explore and find the exit area.
- Trigger the encounter at the intended location.
- Defeating Mini Boss 3 completes Chapter 3.

## Chapter 3 Collectibles

- Maximum separately placed Mana Coins: 80.
- Enemy drops must remain separate from map collectibles.

---

# 11. CHAPTER 4 – ICEDARKNESS WORLD

## Opening Dialogue

- Beear: "This is the final fight."
- Player: "But why do I have to do this?"
- Beear: "You have no other option. Defeat all the bosses and find a way to escape this world."

Display sequentially through Communication Cloud.

## Beear Behaviour

- Beear continuously follows the player.
- Beear does not guide the player.
- Enemies can attack Beear.
- The player must protect Beear.
- Beear disappears during every mini-boss and final boss encounter.
- Beear reappears after each encounter.

## Dynamic Enemy Spawning

Spawn normal enemies throughout valid areas.

Respect collision boundaries and enemy territory rules.

## Mission 1 – Defeat Three Mini-Bosses

Place three mini-bosses at separate predefined locations.

Requirements:

1. The player must explore to find all three.
2. Use directional arrows dropped by normal enemies as optional hints.
3. Every mini-boss has its own encounter.
4. Beear disappears during each encounter.
5. Each defeated mini-boss rewards 10 Mana Coins.
6. Prevent duplicate rewards.

Total mini-boss rewards: 30 Mana Coins.

## Mission 2 – Final Boss

Unlock the final boss only after all three mini-bosses are defeated.

- Reveal the final boss at its designated location.
- Directional arrows must now point towards the final boss.
- Trigger the boss fight when the player reaches the encounter area.
- Beear disappears during the fight.
- Defeating the final boss completes Chapter 4.

After defeating the final boss:

- Beear: "Now the game begins."
- Player: No dialogue for now.

## Chapter 4 Collectibles

- Maximum separately placed Mana Coins: 90.
- Enemy drops and boss rewards do not count towards this limit.

---

# 12. MANA COIN SYSTEM

Create one central Mana Coin management system.

All chapters, enemies, bosses, quests, and shop transactions must use the same currency balance.

### Collection Rules

- Each collectible can be collected only once.
- Update the HUD immediately.
- Prevent duplicate collection.
- Save the collected status.

### Chapter Collectible Limits

| Chapter | Maximum placed collectibles |
|---|---:|
| Chapter 1 | 60 |
| Chapter 2 | 70 |
| Chapter 3 | 80 |
| Chapter 4 | 90 |

These limits apply only to separately placed map collectibles.

Enemy drops and boss rewards are additional.

---

# 13. SHOP SYSTEM

Create two shop sections using the supplied assets.

## Section 1 – Permanent Upgrades and Abilities

Implement the following five upgrades:

| Upgrade | Initial Price | Effect |
|---|---:|---|
| Damage Per Bullet | 10 | +5 bullet damage |
| Health Increase by 5 HP | 10 | +5 maximum HP |
| Gun Special Ability | 30 | Unlock 10-second rapid fire |
| Life Line | 500 | One additional life |
| Beear Protection | 50 | Unlock Beear invincibility ability |

### Dynamic Price Doubling

Every item must have independent price progression.

Example:

- First purchase: 10 Mana Coins.
- Second purchase: 20 Mana Coins.
- Third purchase: 40 Mana Coins.
- Fourth purchase: 80 Mana Coins.

Repeat indefinitely unless the item has a one-time purchase restriction.

Purchasing one item must not affect another item's price.

### Purchase Rules

- Deduct currency immediately.
- Prevent purchases without sufficient currency.
- Never allow a negative balance.
- Update the displayed price immediately.
- Save the purchase and price progression.
- Mark one-time purchases as Purchased.

Gun Special Ability and Beear Protection can each be purchased only once.

## Section 2 – Target and Achievement Rewards

Use the supplied target assets.

| Target | Reward |
|---|---:|
| Complete a chapter without damaging Beear | 30 |
| Complete a chapter without a boss fight | 50 |
| Complete a chapter without fighting normal monsters | 60 |
| Die 5 times | 10 |
| Complete the game 2 times | 500 |
| Complete the game 3 times | 5,000 |

### Claim System

After completing a target:

- Display the Claim button.
- Add the reward to the Mana Coin balance.
- Reset repeatable target progress after claiming.
- Prevent duplicate claims.

### Special Death Target

- Must be completed by dying 5 times.
- Can be claimed a maximum of 10 times.
- Reset the death counter after claiming.
- Permanently remove the target after 10 successful claims.

All target progress, claim counts, and rewards must be saved.

---

# 14. DASHBOARD SYSTEM

Create the main dashboard using the supplied Dashboard assets.

## Start a New Game

- Always start from Chapter 1.
- Reset previous gameplay progress for the new game.
- Ask for the player's name.
- Start the story from the beginning.

## Completed Chapters

- Automatically save every successfully completed chapter.
- Display all completed chapters.
- Allow replaying any completed chapter from its beginning.
- Replaying must not erase overall progression or completed chapter records.

## Continue Game

Display only when the player has an unfinished saved session.

Resume the exact previous state, including:

- Chapter and mission.
- Player location.
- Player and Beear health.
- Mana Coin balance.
- Enemy and boss states.
- Mission progress.
- Collected items.
- Relevant timers and cooldowns.

Do not show Continue Game if no unfinished session exists or the current chapter has been completed.

## Help

Create categories:

1. Player Guide.
2. Enemy Guide.
3. Beear Guide.
4. Boss Guide.
5. Game Rules.

Explain controls, combat, enemies, health, missions, shop, and upgrades.

## Settings

Add a brightness slider.

- Apply brightness changes immediately.
- Save the selected value.
- Restore it when reopening the game.

## Exit Game

Attempt to exit the game.

For browsers where closing the tab is restricted, display a message instructing the player to close the tab manually.

---

# 15. HIDDEN CHEAT CODE SYSTEM

Implement a secret cheat-code system.

**Important: Cheat codes must remain completely hidden from normal players.**

Do not display cheat codes in:
- Dashboard.
- Help section.
- Settings.
- Pause menu.
- Shop.
- Gameplay tutorials.
- Any visible UI.

The player can activate cheats simply by typing the exact words during gameplay.

Cheat input must work without displaying a visible cheat console or cheat menu.

The system should recognize the codes case-insensitively and only trigger after the complete code is entered.

## Cheat A – HERO

When the player types:

HERO

Effect:
- Player becomes completely invincible.
- Player cannot receive any damage.
- Duration: Exactly 10 seconds.
- After 10 seconds, normal damage behaviour returns.

## Cheat B – PARAS

When the player types:

PARAS

Effect:
- Immediately skip the current chapter.
- Mark the current chapter as completed.
- Unlock the next chapter.
- Update chapter progression correctly.
- Prevent broken or incomplete mission states.

In Chapter 4, complete the game progression appropriately.

## Cheat C – MANA

When the player types:

MANA

Effect:
- Immediately add 5,000 Mana Coins.
- Update the HUD.
- Save the updated balance.

## Cheat D – MAX

When the player types:

MAX

Effect:
- Every bullet fired by the player must instantly defeat any normal enemy.
- Every bullet must instantly defeat any mini-boss.
- Every bullet must instantly defeat any boss, including the final boss.
- Apply this effect to all four chapters.

### Cheat System Technical Requirements

1. Cheats must work during normal gameplay.
2. They must not accidentally trigger while entering the player's name or using other legitimate text inputs.
3. Clear the input buffer after a successful activation.
4. Prevent a single completed word from triggering repeatedly.
5. Ensure the effects interact correctly with existing health, combat, and progression systems.
6. Keep cheat activation hidden from ordinary gameplay UI.
7. Ensure all cheat effects work in both desktop and HTML5 builds.

---

# 16. SAVE AND PROGRESSION SYSTEM

Implement a centralized save system.

Save:

- Player name.
- Current chapter.
- Current mission.
- Player health and upgrades.
- Beear health and protection purchase.
- Mana Coin balance.
- Shop purchase history.
- Dynamic item prices.
- Achievement progress.
- Completed chapters.
- Collected Mana Coins.
- Unfinished session.
- Settings.
- Death count and extra lives.

Use reliable persistent storage.

For HTML5, use browser-compatible persistent storage and verify that saved data survives closing and reopening the browser game.

Starting a new game must reset the appropriate gameplay progress without accidentally resetting unrelated settings.

---

# 17. UI AND VISUAL EXPERIENCE

Maintain the supplied game's dark fantasy pixel-art identity.

Use:

- Existing Communication Cloud.
- Existing player HUD.
- Boss health bars.
- Mana Coin counter.
- Ammunition counter.
- Reloading indicator.
- Mission objectives.
- Shop interfaces.
- Pause screen.
- Death screen.
- Chapter Clear screen.

All UI elements must be readable and correctly positioned.

The game must adapt properly to different browser window sizes and screen resolutions without stretching pixel-art assets.

---

# 18. DEVELOPMENT ARCHITECTURE

Create reusable systems for:

1. PlayerController.
2. PlayerHealth.
3. PlayerCombat.
4. WeaponAndAmmo.
5. BeearController.
6. BeearHealth.
7. BeearProtection.
8. EnemyController.
9. EnemySpawner.
10. EnemyTerritory.
11. BossController.
12. BossFightManager.
13. ManaCoinManager.
14. ShopManager.
15. QuestManager.
16. ChapterManager.
17. DashboardManager.
18. SaveManager.
19. DialogueManager.
20. CheatCodeManager.
21. SettingsManager.

Use separate chapter scenes and shared gameplay systems.

Do not create separate versions of the same functionality for each chapter when one reusable system can handle it.

---

# 19. TESTING AND QUALITY ASSURANCE

Test every feature in the actual game.

### Player Testing
- All movement controls.
- Aiming in every direction.
- Continuous shooting.
- Automatic reloading.
- Health regeneration.
- Rapid fire.

### Beear Testing
- Chapter-specific behaviour.
- Health and damage.
- Regeneration.
- Protection activation.
- Cooldown.
- Boss disappearance and reappearance.

### Enemy Testing
- Dynamic spawning.
- Territory detection.
- Aggression and disengagement.
- Damage and health.
- Mana Coin drops.
- Directional arrows.

### Chapter Testing
- All four opening dialogues.
- Mission completion.
- Boss encounters.
- Collectible limits.
- Chapter progression.
- Chapter replay.

### Shop Testing
- Price doubling.
- Purchase restrictions.
- Currency deduction.
- Achievement rewards.
- Death target limit.

### Dashboard Testing
- New Game.
- Continue Game.
- Completed Chapters.
- Replay.
- Help.
- Settings.
- Exit.

### Cheat Testing
- HERO: 10 seconds invincibility.
- PARAS: Correct chapter skipping.
- MANA: Exactly 5,000 additional Mana Coins.
- MAX: One-shot all enemies and bosses.

### Export Testing

Test both:

1. Godot desktop build.
2. HTML5 browser build.

Check that keyboard, mouse, saving, loading, animations, collisions, and gameplay systems work in both versions.

---

# 20. FINAL DEVELOPMENT INSTRUCTIONS

1. Analyse the complete supplied asset package before implementation.
2. Use the existing prompts and asset specifications as the primary gameplay reference.
3. Build the complete Godot project architecture.
4. Implement all four chapters.
5. Use supplied assets wherever applicable.
6. Maintain consistent gameplay systems.
7. Do not omit any requested feature.
8. Do not create non-functional buttons or placeholder mechanics.
9. Do not simplify boss fights into ordinary enemies.
10. Ensure chapter-specific Beear behaviour remains correct.
11. Ensure all game progress is saved properly.
12. Maintain balanced difficulty.
13. Ensure cheat codes work without being publicly displayed.
14. Export a working HTML5 version.
15. Fix errors before declaring the project complete.

**FINAL GOAL:**

Deliver a complete, polished, four-chapter 2D pixel-art action/adventure game built in Godot, playable on desktop and exportable to HTML5.

Every character, enemy, boss, mission, chapter, shop upgrade, reward, dashboard feature, save system, and cheat code must function correctly.

Do not consider development complete until the entire game has been tested from starting a new game in Chapter 1 to defeating the final boss in Chapter 4.