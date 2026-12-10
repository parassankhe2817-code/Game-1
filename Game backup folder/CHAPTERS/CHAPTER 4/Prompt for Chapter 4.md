# Chapter 4 – Icedarkness World

## 1. Opening Dialogue System

At the beginning of Chapter 4, display the following opening dialogues inside the existing **Communication Cloud** system.

**Opening Dialogues:**

- **Beear:** "This is the final fight."
- **Player:** "But why do I have to do this?"
- **Beear:** "You have no other option. Defeat all the bosses and find a way to escape this world."

**Requirements:**
1. Display each dialogue sequentially inside the Communication Cloud.
2. Follow the existing dialogue system, including its animations, transitions, and display behaviour.
3. Do not introduce a new dialogue system.
4. Ensure the player can read each dialogue before the next one appears.

**After defeating the Final Boss:**

Display the following dialogue:

- **Beear:** "Now the game begins."
- **Player:** [No dialogue for now.]

Keep the Player's dialogue empty until further instructions are provided.

---

## 2. Beear Companion and Protection System

Throughout Chapter 4, the player's primary responsibility is to protect Beear from enemy attacks.

**Required Behaviour:**

1. Beear must continuously follow the player throughout the chapter.
2. Beear must follow the player's movement rather than leading or guiding the player.
3. Beear must never independently choose the player's direction or determine the path forward.
4. Enemies must be able to detect, target, chase, and attack Beear.
5. The player must protect Beear from incoming enemy attacks.
6. Maintain an appropriate following distance between Beear and the player.
7. Ensure Beear follows smoothly without getting stuck in walls, obstacles, or environmental objects.
8. Beear should maintain a natural following movement without constantly overlapping or colliding with the player.

**Important:** Beear is a companion who follows the player, not a navigation guide.

---

## 3. Beear Behaviour During Boss Fights

Beear must temporarily disappear whenever a boss fight begins.

**Required Behaviour:**

1. When a boss fight starts, Beear must disappear from the gameplay area.
2. Beear must not participate in the boss fight.
3. Beear must not be targeted or attacked by the boss during the fight.
4. Once the boss fight is completed, Beear must reappear near the player.
5. Restore Beear's normal following behaviour after reappearing.

Ensure this behaviour works consistently for all mini-bosses and the final boss.

---

## 4. Dynamic Enemy Spawn System

All normal enemies (excluding mini-bosses and the final boss) must spawn dynamically throughout the Chapter 4 map.

**Spawn Conditions:**

1. Normal enemies must spawn at different valid locations within the map boundaries.
2. Enemies must never spawn near the player's initial starting location.
3. Enemies must only spawn at locations where they can move freely, detect targets, and perform their attack behaviours.
4. Prevent enemies from spawning inside walls, obstacles, environmental objects, or inaccessible areas.
5. Ensure sufficient surrounding space for enemies to perform their movement and attack animations.
6. Avoid spawning multiple enemies too close to one another.
7. Ensure enemy spawning does not interfere with the player's movement or exploration.
8. Spawned enemies must follow the existing enemy AI and combat systems.

**Important:** Dynamic spawning must respect the actual map layout and collision boundaries.

---

## 5. Enemy Territory and Aggression System

Every normal enemy must have its own independent detection or territory area.

**Required Behaviour:**

1. Whenever a normal enemy spawns, it must automatically receive or generate its own detection/territory area.
2. Each enemy must remain passive while the player is outside its territory.
3. While passive, the enemy must not chase, attack, or actively target the player.
4. When the player enters an enemy's territory, that enemy must become aggressive.
5. Once the player is detected, the enemy can chase and attack according to its existing AI behaviour.
6. When the player leaves the territory, the enemy must follow its existing AI disengagement and return-to-idle rules.
7. Every enemy's territory must operate independently without interfering with other enemies.
8. Enemy detection areas must not overlap in a way that unintentionally triggers other enemies.
9. Ensure territory detection works correctly with dynamically spawned enemies.

**Gameplay Objective:**

Enemies should only become aggressive when the player enters their individual detection areas. They must not be able to detect, chase, or attack the player from anywhere across the map.

This system should encourage strategic exploration and controlled enemy encounters.

---

## 6. Enemy Arrow Drop System

Normal enemies must have a chance to drop directional arrows when defeated.

**Required Behaviour:**

1. A defeated normal enemy must have a configurable chance of dropping a directional arrow.
2. Dropped arrows must indicate the general direction of the next relevant boss-fight location.
3. Arrows must act as optional progression hints rather than directly guiding or automatically navigating the player.
4. Ensure arrows point towards the correct boss or progression objective.
5. Arrows must be collectible or interactable using the existing item collection system, where applicable.
6. Prevent incorrect or random directional indicators that lead players away from their intended objectives.
7. Ensure the arrow direction updates according to the current progression objective.

**Important:** Arrows should help players discover the next objective without removing the exploration aspect of the game.

---

## 7. Mission and Progression System

Chapter 4 must contain two main missions.

### Mission 1 – Find and Defeat All Three Mini-Bosses

**Objective:**

The player must discover and defeat all three mini-bosses located at different positions throughout the map.

**Requirements:**

1. Three mini-bosses must be placed at separate locations across the map.
2. Players must use directional arrows obtained through the Enemy Arrow Drop System to discover their general locations.
3. Each mini-boss must have its own dedicated boss encounter.
4. Beear must temporarily disappear during each mini-boss fight.
5. After defeating each mini-boss, reward the player with **10 Mana Coins**.
6. Track the defeat status of all three mini-bosses.
7. Do not allow the same mini-boss to provide its reward multiple times.

**Total Reward:**

3 mini-bosses × 10 Mana Coins = **30 Mana Coins**.

### Mission 2 – Find and Defeat the Final Boss

**Unlock Condition:**

Mission 2 must become available only after the player has defeated all three mini-bosses.

**Required Behaviour:**

1. Once all three mini-bosses are defeated, activate the final boss encounter.
2. Spawn or reveal the final boss at its designated location near the end of the map.
3. Use the Enemy Arrow Drop System to help the player discover the final boss's location.
4. Ensure directional arrows now point towards the final boss rather than previously defeated mini-bosses.
5. When the player reaches the final boss, initiate the final boss encounter using the existing boss-fight system.
6. Beear must disappear when the final boss fight begins and reappear after the fight ends.
7. Once the final boss is defeated, mark Chapter 4 as completed.

---

## 8. Mini-Boss Placement System

All three mini-bosses must be positioned at different locations throughout the Chapter 4 map.

**Placement Requirements:**

1. Each mini-boss must spawn at a unique, predefined location.
2. Mini-boss locations must be sufficiently far away from the player's starting position.
3. Maintain sufficient distance between all three mini-boss locations.
4. Mini-bosses must not spawn close to one another.
5. Ensure each location provides sufficient space for a proper boss encounter.
6. Prevent mini-bosses from spawning inside walls, obstacles, or inaccessible areas.
7. Mini-bosses must remain inactive until the player reaches their designated encounter area, if the existing boss system supports encounter triggers.

**Important:** The three mini-bosses should be distributed across the map to encourage exploration rather than allowing the player to encounter all of them in one small area.

---

## 9. Mana Coin Collection System

Mana Coins must be placed separately throughout the Chapter 4 map as independent collectibles.

**Requirements:**

1. Distribute collectible Mana Coins across different locations throughout the map.
2. Encourage players to explore the environment to discover and collect these coins.
3. These separately placed Mana Coins must remain independent of enemy drops and boss rewards.
4. The maximum number of separately placed Mana Coins available for collection throughout Chapter 4 must be **90**.
5. Ensure the total number of individually placed collectible Mana Coins never exceeds 90.
6. Track the player's collected Mana Coins accurately.
7. Prevent players from collecting the same Mana Coin more than once.
8. Once collected, a Mana Coin must disappear from the gameplay area.
9. Ensure all collectible Mana Coins are placed in accessible locations and do not overlap with walls or obstacles.

**Important – Mana Coin Limit Clarification:**

The 90-Mana-Coin limit applies exclusively to the separately placed collectible Mana Coins distributed throughout the map.

It does NOT include:
- Mana Coins dropped by normal enemies.
- 10 Mana Coins rewarded for defeating each mini-boss.
- Any other separately defined enemy or boss rewards.

Therefore, the player can collect up to 90 separately placed Mana Coins, in addition to the rewards earned through combat.

---

## 10. General Implementation Guidelines

1. Reuse all existing systems, scripts, animations, UI components, enemy AI, dialogue mechanics, and boss-fight mechanics wherever possible.
2. Do not unnecessarily duplicate existing functionality or create alternative systems when an existing implementation can be extended.
3. Ensure all new systems work together without conflicting with existing gameplay mechanics.
4. Maintain consistent collision detection, enemy targeting, player movement, and companion behaviour.
5. Ensure all missions, boss defeat conditions, rewards, and progression states are tracked correctly.
6. Do not modify the functionality of other chapters.
7. Preserve the existing game's visual style, atmosphere, and gameplay mechanics.
8. Test the complete Chapter 4 progression from the opening dialogue to the final boss defeat.

**Final Expected Gameplay Flow:**

Opening Dialogue → Explore the Map → Fight Normal Enemies → Collect Directional Arrows → Discover Three Mini-Bosses → Defeat All Three Mini-Bosses → Receive 30 Mana Coins → Unlock Final Boss → Follow Directional Arrows → Find and Defeat Final Boss → Beear Reappears → Final Dialogue.

The implementation must preserve the player's freedom to explore while making the progression objectives clear and achievable.