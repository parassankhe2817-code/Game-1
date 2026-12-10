Player – Movement, Combat, Health & Ammo System
1. Player Name & Dialogue System
1. At the beginning of the game, display a screen asking the player to enter their name.
2. The player can enter any name they want.
3. Save the entered name throughout the game.
4. Whenever the player speaks through the Communication Cloud, display the player's entered name instead of the default word "Player".
Example:

If the player enters the name "Paras":
- Paras: Where am I?
- Beear: Follow Me.
- Paras: Who are you?
Important: The entered name must automatically replace "Player" in every player dialogue throughout all four chapters.
2. Player Shooting & Gun Control System
1. The player can shoot bullets in all directions using their gun.
2. The player's mouse controls the aiming direction.
3. Wherever the player moves their mouse, the following must happen:
   - The player's character turns to face the mouse direction.
   - The gun rotates and points towards the mouse cursor.
   - The player can shoot in that direction.
4. When the player presses the Left Mouse Button, shooting starts.
5. The player should be able to shoot continuously while holding the Left Mouse Button.
6. Bullets must travel in the exact direction in which the gun is pointing.
Important: The aiming and shooting system must work smoothly in all directions, including horizontally, vertically, and diagonally.
3. Player Movement & Controls
Implement the following keyboard controls:
Key	Action
D / Right Arrow (→)	Move right
A / Left Arrow (←)	Move left
Spacebar	Jump
C	Crouch
Left Mouse Button	Shoot
Movement requirements:
1. The player should move smoothly in both directions.
2. The player should be able to jump while moving.
3. When the player presses C, the character enters a crouching position.
4. When the player releases C, the character returns to the normal standing position.
5. All controls must respond smoothly without unnecessary delays.
4. Player Health Regeneration – Normal Enemy Encounters
1. The player's health must regenerate automatically when the player is safe.
2. Health regeneration should only happen when the player is not actively fighting normal enemies (excluding bosses).
3. If a normal enemy is attacking or fighting the player, health regeneration must stop.
4. Once the player is no longer fighting normal enemies, health regeneration should automatically start again.
5. Health must never regenerate beyond the player's maximum health limit.
5. Player Health Regeneration – Boss Fights
1. During boss fights, the player's health must regenerate automatically.
2. The player should recover health once every 2 seconds.
3. This regeneration must continue throughout the boss fight, even when the boss is attacking the player.
4. Health must never exceed the player's maximum health limit.
Important: Boss-fight health regeneration must work independently of normal enemy health regeneration rules.
6. Gun Ammunition & Reloading System
Implement the following ammunition system:
Gun ammunition
Infinite reserve ammo
30 / ∞
30 bullets in the magazine · Unlimited reserve ammunition
Reloading rules
1. The gun magazine can hold a maximum of 30 bullets.
2. Each shot consumes 1 bullet.
3. Once all 30 bullets are used, the gun automatically starts reloading.
4. Reloading takes exactly 1 second.
5. After 1 second, the magazine automatically refills to 30 bullets.
6. The player can immediately start shooting again.
   Reload duration
   
   1 second
Additional requirements:
- Display the remaining bullets on the game's HUD.
- Display a clear reloading indicator while reloading.
- The player cannot shoot during the reloading process.
- Reloading must happen automatically without requiring the player to press any key.
7. when player buy "Gun special ability" , he can do rapid fire for 10 second when player click right click on the mouse
- cooldown time : 10 seconds
- We can buy "Gun Special Ability" Only one time
8. Overall Implementation Requirements
- All player mechanics must work consistently throughout all four chapters.
- Player movement, aiming, shooting, health regeneration, and reloading must work independently without interfering with one another.
- Ensure that keyboard and mouse controls work smoothly.
- Do not break existing chapter mechanics, boss fights, enemy AI, or the Beear system.
- Maintain consistent player health and ammunition values when transitioning between chapters, unless an existing game mechanic specifically resets them.