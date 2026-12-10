# CHAPTER 1 – Dark World

## 1. Opening Scene and Communication Dialogue

At the beginning of Chapter 1, the player should experience a mysterious opening scene.

All dialogues must appear inside the **Communication Cloud UI**.

**Opening Dialogue:**

- **Player:** Where am I?
- **??? :** Help! Help!
- **Player:** Who are you?
- **??? :** Help! Help!

The mysterious character's identity must remain hidden until the player finds Beear.

## 2. Finding Beear – Mission 1

**Mission 1: Find Beear**

The player's first objective is to locate Beear somewhere on the Chapter 1 map.

Once the player finds Beear, initiate the following dialogue through the Communication Cloud UI:

- **Player:** Who are you?
- **Beear:** Follow Me.

After this communication is completed:

- Mark Mission 1 as completed.
- Trigger the appearance of Mini Boss 1.
- Start the chase sequence.

## 3. Mini Boss 1 – Surprise Chase Sequence

Immediately after the player finishes communicating with Beear, Mini Boss 1 must suddenly appear behind the player.

**Required behaviour:**

1. Mini Boss 1 should create a surprise encounter.
2. It must immediately start chasing the player.
3. It should attempt to catch the player.
4. It must also perform attacks against the player.
5. All attacks, animations, damage mechanics, and attack behaviour must follow the specifications inside the **Mini Boss 1 folder**, located at:

`Chapters/Chapter 1/Mini Boss 1/`

Do not create unrelated or random attacks. Reuse the existing attack specifications and assets from this folder.
6. Mini Boss 1 speed is slow than a player , so that game remains playable for players

## 4. Beear's Guidance System

After the communication, Beear must guide the player towards the chapter's exit.

- Beear should show the player the correct path towards the exit.
- The player must be able to understand which direction to follow.
- The guidance should remain functional during the chase sequence.
- Beear must never become a target for enemies or receive enemy damage in Chapter 1.

## 5. Beear Spawn System

Beear must spawn dynamically somewhere on the Chapter 1 map.

**Spawn conditions:**

- Beear can spawn anywhere within the valid map boundaries.
- Beear must spawn far away from the player's starting position.
- Beear must spawn far away from the chapter exit.
- Beear must never spawn outside the playable map.
- Ensure that Beear is discoverable and not stuck inside obstacles or inaccessible locations.

Avoid placing Beear at predictable or fixed locations on every playthrough.

## 6. Enemy Spawn System

All normal enemies (excluding bosses and mini-bosses) can spawn dynamically throughout Chapter 1.

**Spawn conditions:**

- Enemies can spawn anywhere within valid map boundaries.
- Enemies must never spawn near the player's starting area.
- Enemies must spawn at valid locations where they can move and attack properly.
- Prevent enemies from spawning inside walls, obstacles, or inaccessible areas.

## 7. Enemy Territory and Aggression System

Every normal enemy must have its own territory or detection area.

**Required behaviour:**

1. When an enemy spawns, it creates or receives a predefined detection/territory area.
2. The enemy must remain passive while the player is outside its territory.
3. The enemy must not chase, attack, or actively target the player outside its territory.
4. Once the player enters the enemy's territory, the enemy becomes aggressive.
5. The enemy can then detect, chase, and attack the player according to its existing AI behaviour.
6. When the player leaves the territory, follow the existing enemy AI rules for disengagement.

This system should make enemy encounters more strategic rather than allowing enemies to attack the player from anywhere on the map.

## 8. Beear Protection System

**Important rule: No enemy is allowed to attack Beear in Chapter 1.**

- Normal enemies must never target Beear.
- Mini Boss 1 must never attack Beear.
- Bosses must never attack Beear.
- Beear must remain protected throughout Chapter 1.
- Enemies should only target the player.

Implement this as a dedicated targeting restriction rather than relying only on enemy behaviour.

## 9. Enemy Drop and Reward System

Enemy drops must change depending on whether the player has found Beear.

### Before finding Beear

Whenever the player kills a normal enemy:

- The enemy drops a directional arrow.
- The arrow must indicate the direction in which Beear is currently located.
- The arrow should help the player discover Beear.
- Continue this behaviour until the player successfully finds Beear.

### After finding Beear

Once the player has successfully found Beear:

- Normal enemies must stop dropping directional arrows.
- Every killed normal enemy must drop exactly **2 Mana Coins**.
- The Mana Coin reward must be collectible by the player.

Ensure that the drop system correctly checks the player's Beear discovery status before generating rewards.

## 10. Mana Coin Collection System

Mana Coins must be separately distributed throughout the Chapter 1 map.

**Requirements:**

- Place collectible Mana Coins at different locations throughout the map.
- Players must manually explore and collect them.
- These coins must be separate from enemy drops.
- The maximum number of Mana Coins that a player can collect from the Chapter 1 map must be **60**.
- Ensure that the total number of separately placed collectible Mana Coins never exceeds 60.
- Track the collected Mana Coins correctly.
- Prevent players from collecting the same Mana Coin multiple times.

The 60-coin limit applies to the separately placed Mana Coins across the map. 

---

# 11. Chapter 1 Completion System

The player must have two different ways to complete Chapter 1.

**Mission 2: Escape the Chapter**

### Way 1 – Boss Battle

- The player chooses to fight the boss.
- The player must defeat the boss successfully.
- After defeating the boss, the chapter is considered completed.
- Trigger the appropriate chapter completion sequence.

### Way 2 – Follow Beear

- The player follows the path shown by Beear.
- The player navigates through the map while avoiding or escaping enemies.
- The player reaches the chapter exit.
- Once the player successfully reaches the exit, Chapter 1 is completed.
- Trigger the appropriate chapter completion sequence.

Both methods must independently trigger successful chapter completion.

# 12. Important Development Instructions

- Preserve the existing game architecture and gameplay systems.
- Do not unnecessarily modify other chapters.
- Reuse existing enemy, boss, mini-boss, attack, animation, and UI assets.
- Check the existing Chapter 1 folder before implementing new functionality.
- Ensure that all communication dialogues appear inside the Communication Cloud UI.
- Ensure that the two chapter completion methods work independently.
- Prevent bugs involving enemy targeting, Beear spawning, enemy spawning, and reward drops.
- Maintain compatibility with the existing Mana Coin collection and shop systems.
- Do not remove or replace existing functionality that is unrelated to these requirements.

## 13. Final Testing Checklist

Before declaring Chapter 1 complete, verify:

- [ ] Opening communication dialogue works correctly.
- [ ] Player can find Beear.
- [ ] Beear's communication dialogue works.
- [ ] Mini Boss 1 appears immediately after communication.
- [ ] Mini Boss 1 chases and attacks the player.
- [ ] Beear guides the player towards the exit.
- [ ] Beear spawns far from both the player and exit.
- [ ] Normal enemies never spawn near the starting area.
- [ ] Enemies remain passive outside their territories.
- [ ] Enemies become aggressive when the player enters their territories.
- [ ] No enemy or boss attacks Beear.
- [ ] Enemies drop directional arrows before Beear is found.
- [ ] Enemies drop exactly 2 Mana Coins after Beear is found.
- [ ] Separately placed Mana Coins can be collected.
- [ ] Maximum separately placed Mana Coin collection is 60.
- [ ] Boss defeat successfully completes Chapter 1.
- [ ] Following Beear to the exit successfully completes Chapter 1.

**FINAL REQUIREMENT:** Implement the complete Chapter 1 experience according to these specifications. Do not consider the chapter finished until both escape methods, all enemy behaviours, Beear's guidance, and all reward systems have been implemented and tested successfully.
