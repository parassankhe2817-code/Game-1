# CHAPTER 2 – Lava World

## 1. Beear Guidance and Chapter Progression

- At the beginning of Chapter 2, the player must follow Beear.
- Beear should guide the player through the map by moving along a predefined path.
- Beear must lead the player towards the boss fight area.
- The player should be able to understand the direction naturally by observing Beear's movement.
- Beear must not move too far ahead of the player. Maintain a reasonable distance so the player can follow comfortably.

## 2. Protect Beear – Escort Mission

During this section, the player must protect Beear from incoming enemies.

**Required Behaviour:**

1. Enemies should spawn along the player's progression route.
2. Enemies can detect, chase, and attack both the player and Beear.
3. Beear must have its own health system.
4. When enemies attack Beear, its health must decrease.
5. The player must be able to eliminate enemies to protect Beear.
6. Beear should continue following its predefined path when the surrounding area is safe.
7. If enemies are nearby, Beear should behave appropriately without breaking the escort sequence.
8. The player must ensure Beear survives until they reach the boss fight area.

**Important:** Beear must be treated as a character that requires protection, not just an NPC that follows the player.

## 3. Beear Disappearance During Boss Fight

- When the player enters the boss fight area and the boss fight officially begins, Beear must disappear.
- Beear should stop following the player.
- Its disappearance must be properly synchronized with the boss fight introduction.
- Beear must not interfere with the boss fight or become a target during the encounter.
- Ensure Beear does not unexpectedly reappear during the boss fight.

## 4. Dynamic Enemy Spawn System

All normal enemies (excluding bosses and mini-bosses) must spawn dynamically throughout Chapter 2.

### Spawn Conditions

1. Enemies can spawn at valid locations throughout the Chapter 2 map.
2. Never spawn enemies near the player's initial starting area.
3. Enemies must spawn only at locations where they can move, navigate, and attack properly.
4. Prevent enemies from spawning inside walls, obstacles, platforms, or inaccessible areas.
5. Ensure enemies do not spawn directly on top of the player or Beear.
6. Maintain appropriate distances between spawned enemies.
7. Avoid excessive enemy spawning that could negatively affect game performance.
8. Enemy spawning should feel natural and balanced rather than repetitive or predictable.

**Important:** Use the existing map boundaries, collision system, and navigation logic to validate every spawn position.

## 5. Enemy(except bosses) Territory and Aggression System

Every normal enemy must have its own predefined territory or detection area.

### Required Behaviour

**A. Territory Initialization**
1. Whenever a normal enemy spawns, it must automatically receive a predefined detection or territory area.
2. Each enemy's territory should be configurable independently.

**B. Passive Behaviour**
1. While the player is outside an enemy's territory, that enemy must remain passive.
2. The enemy must not chase, attack, or actively target the player outside its territory.
3. The enemy should continue its existing idle, patrol, or passive behaviour.

**C. Aggressive Behaviour**
1. When the player enters an enemy's territory, the enemy must detect the player.
2. The enemy should switch from passive mode to aggressive mode.
3. It can then chase, pursue, and attack the player according to its existing AI behaviour.
4. The enemy must respect existing attack ranges, cooldowns, and movement rules.

**D. Disengagement Behaviour**
1. When the player leaves the enemy's territory, follow the existing enemy AI disengagement rules.
2. The enemy should stop pursuing the player when its disengagement conditions are satisfied.
3. It should return to its previous passive or patrol behaviour.

**Important:** Normal enemies must never be able to detect, chase, or attack the player from anywhere on the map. Their aggression must be controlled by their individual territory boundaries.

## 6. Mana Coin Drop System

Whenever a normal enemy is successfully killed by the player:

- The enemy must drop exactly **1 Mana Coin**.
- The Mana Coin should spawn at or near the enemy's death location.
- The player must be able to collect it through the existing Mana Coin collection system.
- The coin must be added to the player's total Mana Coin balance after collection.
- Ensure each enemy drops its reward only once.
- Prevent duplicate Mana Coin drops when an enemy's death animation or death event is triggered multiple times.

## 7. Mini Boss 2 – Final Map Encounter

- Mini Boss 2 must appear at the end of the Chapter 2 map.
- The encounter should be triggered when the player reaches the designated final encounter area.
- Mini Boss 2 must have a proper introduction before attacking the player.
- The encounter should feel like a significant challenge and a conclusion to Chapter 2's progression.
- Ensure Mini Boss 2 is separate from the normal enemy spawning system.
- Mini Boss 2 must not spawn randomly throughout the map.
- Prevent Mini Boss 2 from appearing multiple times due to repeated trigger activation.

## 8. Technical Requirements and Quality Assurance

- Integrate all new mechanics with the existing game architecture.
- Reuse existing enemy AI, combat, health, collision, navigation, and Mana Coin systems wherever possible.
- Do not unnecessarily duplicate existing scripts or systems.
- Ensure Beear's escort behaviour, health system, and boss fight disappearance work correctly.
- Ensure normal enemy spawning does not conflict with boss or mini-boss encounters.
- Maintain smooth performance and stable gameplay.
- Preserve all existing Chapter 1 mechanics and functionality.
- Do not break existing player controls, combat systems, animations, UI, or progression.

## 9. Mana Coin Collection System

Mana Coins must be separately distributed throughout the Chapter 1 map.

**Requirements:**

- Place collectible Mana Coins at different locations throughout the map.
- Players must manually explore and collect them.
- These coins must be separate from enemy drops.
- The maximum number of Mana Coins that a player can collect from the Chapter 1 map must be **70**.
- Ensure that the total number of separately placed collectible Mana Coins never exceeds 70.
- Track the collected Mana Coins correctly.
- Prevent players from collecting the same Mana Coin multiple times.

The 70-coin limit applies to the separately placed Mana Coins across the map. 

### Final Testing Checklist

Before considering Chapter 2 complete, verify:

1. Beear correctly guides the player towards the boss fight.
2. The player can protect Beear from incoming enemies.
3. Enemies can damage Beear.
4. Beear disappears when the boss fight begins.
5. Normal enemies spawn only at valid map locations.
6. Normal enemies never spawn near the starting area.
7. Every normal enemy has its own territory.
8. Enemies remain passive outside their territories.
9. Enemies become aggressive when the player enters their territories.
10. Enemies disengage according to their existing AI rules.
11. Every normal enemy drops exactly 1 Mana Coin when killed.
12. Mini Boss 2 appears at the end of the map.
13. Mini Boss 2 spawns only once.
14. All Chapter 1 functionality remains unaffected.
15. Mana Coin Collecting System

**DEVELOPMENT PRIORITY:** Focus on implementing fully functional gameplay mechanics rather than creating placeholder systems. Test every mechanic in the actual game before marking it complete.