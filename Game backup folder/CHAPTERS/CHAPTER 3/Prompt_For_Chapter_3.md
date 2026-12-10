# Chapter 3 – Heaven world

## 1. Opening Dialogue System

At the beginning of Chapter 3, display the opening dialogues inside the **Communication Cloud**.

**Opening Dialogue:**

- **Beear:** "Further path of this world, I don't know."
- **Player:** "How am I supposed to know?"
- **Beear:** "Figure it out."

Display each dialogue sequentially inside the Communication Cloud, following the existing dialogue system.

## 2. Beear Companion and Protection System

In Chapter 3, the player's objective is to protect Beear from enemy attacks.

**Required Behaviour:**

1. Beear must follow the player throughout the chapter.
2. Beear must follow the player's movement rather than guiding or leading the player.
3. Beear must not independently decide the player's direction or show the way forward.
4. Enemies must be able to detect, target, and attack Beear.
5. The player must protect Beear from incoming enemy attacks.
6. Beear should maintain appropriate distance from the player while following.

## 3. Beear Behaviour During Boss Fights

When a boss fight begins between the player and the boss:

- Beear must temporarily disappear from the gameplay area.
- Beear must not participate in the boss fight.
- Once the boss fight ends, follow the existing companion reappearance rules.

## 4. Dynamic Enemy Spawn System

All normal enemies (excluding bosses and mini-bosses) must spawn dynamically throughout the Chapter 3 map.

**Spawn Conditions:**

1. Enemies can spawn at different valid locations within the map boundaries.
2. Enemies must never spawn near the player's starting location.
3. Enemies must spawn only at locations where they can move, detect the player, and attack properly.
4. Prevent enemies from spawning inside walls, obstacles, environmental objects, or inaccessible areas.
5. Ensure enemies have sufficient space to perform their movement and attack behaviours.
6. Avoid spawning multiple enemies too close to each other.

## 5. Enemy Territory and Aggression System

Every normal enemy must have its own predefined detection or territory area.

**Required Behaviour:**

1. When an enemy spawns, it must automatically receive or create its own detection/territory area.
2. The enemy must remain passive while the player is outside its territory.
3. While passive, the enemy must not chase, attack, or actively target the player.
4. Once the player enters the enemy's territory, the enemy must become aggressive.
5. After detecting the player, the enemy can chase and attack according to its existing AI behaviour.
6. When the player leaves the enemy's territory, the enemy must follow its existing AI disengagement rules.
7. Ensure each enemy's territory operates independently without interfering with other enemies.

**Gameplay Objective:** This system should make enemy encounters more strategic and controlled. Enemies should not be able to detect, chase, or attack the player from anywhere across the map.

## 6. Enemy Arrow Drop System

Normal enemies must have a chance to drop directional arrows when defeated.

**Required Behaviour:**

1. Enemies can drop arrows after being defeated.
2. These arrows must indicate the direction of the boss fight.
3. The arrows should help players understand the general direction of progression without directly guiding them.
4. Ensure the arrow indicators point towards the correct boss-fight location.

## 7. Mini-Boss 3 – Final Map Encounter

Mini-Boss 3 must appear near the end of the Chapter 3 map.

**Required Behaviour:**

1. The player must explore the map and find the exit area.
2. At the end of the exit path, the player must encounter Mini-Boss 3.
3. Mini-Boss 3 must act as the final challenge of Chapter 3.
4. The player must defeat Mini-Boss 3 to complete the chapter.
5. Ensure the mini-boss encounter is triggered at the intended location and not randomly throughout the map.

## 8. Chapter Completion System

Chapter 3 must be marked as **CLEARED** only after the player successfully defeats Mini-Boss 3.

**Completion Conditions:**

- Defeating Mini-Boss 3 triggers the chapter-clear event.
- Display the existing Chapter Clear screen or animation.
- Update the game's chapter progression system accordingly.

## 9. Mana Coin Collection System

Mana Coins must be distributed separately throughout the Chapter 3 map.

**Requirements:**

1. Place collectible Mana Coins at different locations across the map.
2. Players must manually explore the environment to discover and collect these coins.
3. Mana Coins must be separate from enemy drops and must not be generated through enemy defeat rewards.
4. The maximum number of separately placed collectible Mana Coins across the entire Chapter 3 map must be **80**.
5. Ensure the total number of placed collectible Mana Coins never exceeds 80.
6. Track the number of Mana Coins collected by the player correctly.
7. Each Mana Coin must be collectible only once.
8. Once collected, a Mana Coin must disappear and must not become collectible again.
9. Ensure the collection system accurately updates the player's total Mana Coin count.

**Important:** The 80-coin limit applies exclusively to manually placed Mana Coin collectibles throughout the Chapter 3 map. Enemy drops and other reward systems must remain separate from this limit.

---

## 10. Important Development Instructions

- Preserve all existing game mechanics, systems, and player controls unless a change is explicitly required above.
- Integrate these features with the existing enemy AI, companion system, dialogue system, and chapter progression system.
- Avoid introducing duplicate systems when existing functionality can be reused.
- Ensure all mechanics work correctly together without interfering with one another.
- Test enemy spawning, enemy aggression, Beear's companion behaviour, arrow drops, the Mini-Boss 3 encounter, and Mana Coin collection.
- Ensure Chapter 3 can be completed successfully without gameplay-breaking bugs.