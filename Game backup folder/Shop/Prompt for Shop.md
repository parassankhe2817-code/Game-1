# Shop System

## Section 1: Shop Purchasing System

### 1. Dynamic Price Increase System

Whenever a player purchases an item from the shop, the price of that specific item must double for its next purchase.

- The first purchase costs the item's original price.
- After the first purchase, its price doubles.
- After the second purchase, its price doubles again.
- This process continues with every subsequent purchase.

**Important rules:**
- Each shop item must have its own independent price progression.
- Purchasing one item must not affect the price of any other item.
- The increased price must be displayed immediately after a successful purchase.
- The price progression must remain saved and must not reset when the player closes and reopens the shop.

### 2. Mana Coin Requirement

- Players can purchase an item only if they have enough Mana Coins to afford it.
- If the player has insufficient Mana Coins, the purchase must not be allowed.
- Display an appropriate message when the player does not have enough Mana Coins.
- Deduct the required Mana Coins immediately after a successful purchase.
- Never allow the player's Mana Coin balance to become negative.

---

## Section 2: Mana Coin Rewards and Targets

### 1. Target Completion Rewards

- Display a list of available targets that players can complete to earn Mana Coins.
- Each target must have its corresponding Mana Coin reward.
- Use the target names, reward amounts, icons, and other assets provided in the **Shop → Section 2 Assets** folder.
- Display the required target and its corresponding reward clearly.
- Players must complete the specified target conditions to become eligible for the reward.

### 2. Incomplete Targets

- If a player fails to complete a target, they must not receive any Mana Coins.
- Mana Coins must only be awarded after the target's completion conditions are successfully met.

### 3. Target Reset System

- After completing a target, display a **Claim** button.
- Once the player claims the reward:
  1. Add the specified Mana Coins to the player's balance.
  2. Reset the target's progress to zero.
  3. Make the target available for completion again.
- Players must be able to repeat eligible targets and earn their rewards multiple times.

### 4. Special Rule: Die 5 Times Target

The **"Die 5 Times"** target has a special completion limit.

- The player must die 5 times to complete this target.
- After completing it, the player can claim the specified Mana Coin reward.
- Once the reward is claimed, reset the death counter to zero.
- This target can be completed and claimed a maximum of **10 times**.
- After the player has successfully claimed the reward 10 times, permanently remove the "Die 5 Times" target from Section 2.
- Do not allow the player to complete or claim this target again after reaching the 10-claim limit.

**Important:** Count only successfully claimed rewards toward the 10-time limit, not simply the number of times the player dies.

---

## General Requirements

- Both shop sections must work together with the same Mana Coin balance.
- All purchases, rewards, target progress, item prices, and claim counts must be saved.
- Progress must remain intact when the player changes chapters, closes the shop, or restarts the game.
- Prevent duplicate reward claims and accidental multiple purchases from a single interaction.
- Ensure that all displayed prices, rewards, and Mana Coin balances update immediately after every transaction.
- Maintain a clear and consistent shop interface.