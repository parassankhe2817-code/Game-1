# SHOP MENU : SECTION 1 — Complete Game UI Asset Pack

Every visual element, icon, button, panel, text label, and numeric value from `SHOP MENU : SECTION 1` has been extracted into transparent RGBA PNG assets and structured JSON metadata.

## 1. Screen & HUD Information Extracted
- **Screen Title**: `SHOP MENU : SECTION 1`
- **Top-Right Currency HUD**: `CURRENT MANA:` `0` (with octagonal glowing cyan Mana Coin icon)
- **Navigation Tabs**:
  - `[ SECTION 1 ]` (Active state — bright cyan border & glowing fill)
  - `[ SECTION 2 ]` (Inactive state — muted slate border & dim fill)
- **Footer Controls**:
  - `BACK` button (bottom-left)
  - `SELECT AN UPGRADE TO BUY` instruction prompt (bottom-center)

## 2. All 5 Shop Upgrades (Complete Data)
| Slot | Upgrade Title | Subtitle / Effect | Cost | Action | Icon Asset |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | **DAMAGE PER BULLET** | **INCREASE BY 5** (`+5` bullet damage) | **10 MANA COINS** | `BUY` | `03_upgrade_icons/icon_01_damage_per_bullet.png` |
| 2 | **HEALTH INCREASE BY 5HP** | `+5 HP` max health boost | **10 MANA COINS** | `BUY` | `03_upgrade_icons/icon_02_health_increase_5hp.png` |
| 3 | **GUN SPECIAL ABILITY** | **(RAPID FIRE FOR 10 S)** (`10s` duration) | **30 MANA COINS** | `BUY` | `03_upgrade_icons/icon_03_gun_special_ability_10s.png` |
| 4 | **LIFE LINE** | **(SECOND LIFE)** (`+1` revive/extra life) | **500 MANA COINS** | `BUY` | `03_upgrade_icons/icon_04_life_line.png` |
| 5 | **BEEAR PROTECTION** | **(INVISIBLE ARMOR ON BEEAR)** | **50 MANA COINS** | `BUY` | `03_upgrade_icons/icon_05_beear_protection.png` |

## 3. Folder Structure
- `01_full_screens/`
  - `full_reference_screen.png` (`1024x562`) — Complete original shop screen reference
  - `background_clean.png` (`1024x562`) — Clean dark misty gothic ruins background without UI or corner watermark
  - `ui_overlay_transparent.png` (`1024x562`) — Full UI layer isolated on a transparent alpha background
- `02_ui_panels_and_buttons/`
  - `main_shop_panel_complete.png` — Main rounded shop container with all 5 rows
  - `tab_section_1_active.png` — `[ SECTION 1 ]` active tab
  - `tab_section_2_inactive.png` — `[ SECTION 2 ]` inactive tab
  - `tabs_bar_combined.png` — Combined `[ SECTION 1 ]` + `[ SECTION 2 ]` tab strip
  - `btn_buy.png` — Glowing cyan `BUY` button
  - `btn_back.png` — Dark slate `BACK` button
  - `mana_coin_icon_large.png` — Large HUD Mana Coin sprite
  - `mana_coin_icon_small.png` — Small row price Mana Coin sprite
- `03_upgrade_icons/` (Transparent RGBA sprites)
  - `icon_01_damage_per_bullet.png`
  - `icon_02_health_increase_5hp.png`
  - `icon_03_gun_special_ability_10s.png`
  - `icon_04_life_line.png`
  - `icon_05_beear_protection.png`
- `04_upgrade_row_cards/` (Complete individual row cards with rounded-corner transparency)
  - `row_01_damage_per_bullet_card.png`
  - `row_02_health_increase_card.png`
  - `row_03_gun_special_ability_card.png`
  - `row_04_life_line_card.png`
  - `row_05_beear_protection_card.png`
- `05_text_and_hud_overlays/` (Transparent RGBA text & price layers)
  - `title_shop_menu_section_1.png`
  - `hud_current_mana_0_full.png`
  - `label_current_mana.png`
  - `value_mana_0.png`
  - `footer_select_upgrade_to_buy.png`
  - `text_01_damage_per_bullet.png` .. `text_05_beear_protection.png`
  - `price_01_10_mana_coins.png` .. `price_05_50_mana_coins.png`
- `06_reusable_blank_templates/` (Blank containers/buttons for dynamic Godot UI)
  - `main_panel_empty_template.png`
  - `row_card_empty_template.png`
  - `btn_buy_blank.png`
  - `btn_back_blank.png`
- `07_data_and_manifest/`
  - `shop_section_1_data.json`
  - `ASSETS_MANIFEST.md`
