# Red Alert: Ukraine - OpenRA Edition

## 1.5.6

- Redrew the Recon Saboteur from a reference photo: a navy knit cap, a painted face, striped woodland camouflage with player-colored shoulders, a small waist pouch, and a knife as the only weapon.
- HUR agents now regenerate 2% of their health every second after five seconds without damage. Their health stays at 8000. Raised their build limit from 3 to 5 and noted the limit and regeneration in the Ukrainian tooltip.
- HUR agents and Recon Saboteurs answer attack orders with the recorded Ukrainian and Russian Thief acknowledgments instead of the English ones.

## 1.5.5

- Replaced the Russian faction's Thief in the build menu with the Recon Saboteur. The unit retains stealth, infiltration and vehicle capture, attacks infantry at close range with a knife that deals Attack Dog damage, and detects cloaked units and mines within four cells.
- Reworked the Recon Saboteur's eight-direction sprite with a smaller navy knit cap, a rectangular backpack, a knife, player-colored uniforms, and standard infantry death animations. Updated the knife cameo to match the stock OpenRA infantry style and revised the Ukrainian tooltip.
- Russia bots train Recon Saboteurs to scout ahead, intercept infantry, and capture exposed vehicles.
- Localized building capture and infiltration announcements and unit acknowledgments for Ukraine and Russia. Restored the original Ukrainian and Russian recordings for building notifications and engineers. HUR agents and Recon Saboteurs use their recorded Thief acknowledgments for infiltration orders.
- Removed the UAV operator's muzzle flash from standing and prone drone-launch animations.
- Restricted Chronosphere construction to the standard Allied factions, including after other factions capture an Allied Construction Yard.

## 1.5.4

- The Thief uses Russian acknowledgments when boarding or capturing vehicles for the Russia faction.

## 1.5.3

- The HUR Agent now uses the regular Thief acknowledgments when boarding or capturing a vehicle.

## 1.5.2

- Show the Flamingo missile on each charged launch pad in the compatibility build.

## 1.5.1

- Fixed the Ukrainian EVA announcement cutting off when leaving a mission.
- Restored the stock APC model for the Allies while keeping Ukraine's BTR.
- Moved main-menu reinforcements outside the visible area.
- Added Russian EVA and unit recordings for the Russia faction.
- The release builder takes the version from this changelog and displays it in the OpenRA main menu. The compatibility build adds the `-compat` suffix.

## 1.5.0

### Ukrainian localization

- Ukrainian is enabled by default. The main menu, settings, lobby, map editor, installer, in-game notifications, and unit descriptions for all factions are available in Ukrainian.
- Translated the titles, briefings, objectives, and written dialogue for 59 Red Alert missions.
- Added new English-language EVA announcements and unit voice responses for the Ukrainian faction.

### Main menu

- Added a trident shield icon and new **Red Alert: Ukraine - OpenRA Edition** branding.
- The background battle pits Ukraine and England against the USSR and Russia. All four sides receive reinforcements.
- Added concrete walls, barbed wire, and sandbags in front of each base, with gaps for troops to pass through. Ukraine fields a Stugna-P emplacement and a drone bunker. England has a gun turret and a pillbox. Each Soviet base has a Tesla Coil and a flame tower.

### Installation and compatibility

- Added **`RedAlert-Ukraine.exe`**, a Windows x64 launcher with a built-in icon. It starts the mod using your existing OpenRA installation.
- Requires **OpenRA `release-20250330`**. Extract the archive into the OpenRA folder containing `RedAlert.exe`. All multiplayer participants need the same mod version.
- Translated missions have new map IDs. Older saves and replays for those missions may fail to load.

[Installation guide](INSTALL.md)
