Beear – Behaviour, Health Regeneration & Protection System
1. Chapter 1 – Beear Behaviour
- In Chapter 1, Beear must continuously move forward without stopping, even when enemies appear in front of it.
- Beear must never stop to fight or react to normal enemies in this chapter.
2. Chapters 2–4 – Enemy Detection Behaviour
- From Chapter 2 to Chapter 4, Beear must detect nearby enemies, excluding bosses.
- Whenever Beear detects a normal enemy, it must:
  - Stop moving at its current position.
  - Shake slightly to show that it is scared.
  - Remain in that position until the player defeats the enemy.
- Once the enemy is defeated, Beear resumes following the player or its assigned movement path.
- Bosses and mini-bosses must not trigger this behaviour.
3. Beear Health System
- Beear must have its own health system.
- Whenever Beear takes damage from an enemy, its health must decrease accordingly.
- Beear must never regenerate health while it is taking damage or is under attack.
- Health regeneration must begin only when Beear is safe and no enemies are attacking it.
- Once Beear becomes safe, its health should gradually regenerate until it reaches maximum health.
4. Beear Protection – Activation System
- After purchasing "Beear Protection" from the shop, the player can activate it by pressing the R key.
- Upon activation:
  - Beear receives 5 seconds of complete invincibility.
  - During these 5 seconds, Beear cannot take any damage from enemies.
  - Display a visual effect around Beear to indicate that protection is active.
- After the 5-second protection period ends, Beear becomes vulnerable to enemy attacks again.
5. Beear Protection – Cooldown System
- Beear Protection has a 10-second cooldown.
- The cooldown begins immediately after the 5-second invincibility period ends.
- The player cannot activate Beear Protection while it is on cooldown.
- Once the cooldown finishes, the player can activate it again.
6. Beear Protection – Shop Purchase Restrictions
- The player can purchase "Beear Protection" only once throughout the entire game.
- After purchasing it:
  - The shop must mark the item as Purchased.
  - The player cannot purchase it again.
  - The protection ability remains permanently unlocked for the rest of the game.
7. Important Implementation Rules
- Beear Protection must work consistently across all four chapters.
- Protection must prevent all incoming enemy damage during its active duration.
- The protection ability must not restore Beear's health; it only prevents incoming damage.
- Health regeneration and protection must work independently of each other.
- The cooldown must not reset when changing chapters.
Important: The system must maintain Beear's health, protection duration, cooldown, and purchase status correctly throughout the entire game.