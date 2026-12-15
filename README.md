# HL2-AutoBhop (ABH)
Auto-bunnyhop allows players to jump easier by holding the Space key.\
This variant is based on AFH-movement style and allows players to gain speed w/o having to move backwards.

Script goes as a [VSP](https://developer.valvesoftware.com/wiki/Server_plugins) server plugin, built via third-party frameworks [Metamod:Source](https://developer.valvesoftware.com/wiki/Metamod_(Source)) and SourceMod, and uses their API symbols. It is not an SDK-mod or injection software!

### [ ⏩ Download ABH.zip (Latest)](https://github.com/noa1mbot/HL2-AutoBhop/releases/download/v1.0.4/ABH.7z)

## Installation
1) Double-click `AutoBhop_INSTALL.bat` to automatically install the ABH mod into your game directory.
2) Run the game.
3) Hold the Space bar to auto-bunnyhop.

If you don't want to run `AutoBhop_INSTALL.bat` or if the installation fails, you can install the mod manually. Simply copy the Half-Life 2 folder and merge it with the existing folder in your game directory: `X:\SteamLibrary\steamapps\common\Half-Life 2`
<details>
  
<summary><b>Show contents...</b></summary>

After installation, you will find the following **addons** folders by these directories:
- `..\Half-Life 2\hl2_complete\addons\sourcemod\plugins\sm_bhop.smx`
- `..\Half-Life 2\hl2\addons\..`
- `..\Half-Life 2\episodic\addons\..`
- `..\Half-Life 2\ep2\addons\..`
- `..\Half-Life 2\lostcoast\addons\..`
</details open>

## ConVars
Use in console `st_bhop 0` to disable auto-bunnyhop.

- **st_bhop** 					— Allows player jump automatically while holding jump button (def. "1").
- **st_bhop_allow_walk**		— Makes standing bunnyhop more efficient. This method is based on +walk input (def. "1").
- **st_bhop_afh** 				— Enable AFH method (Accelerated Forward Hopping) (def. "1").
- **st_bhop_allow_autouncrouch** — Allow auto-uncrouch while duck bunnyhopping (def. "1").

## UNINSTALL
Note that `AutoBhop_DELETE.bat` removes only the Metamod:Source loader plugin.
If you would like to fully remove ABH mod, so remove manually all folders **addons** from the HL2 episodes (hl2_complete / hl2 / episodic / ep2 / lostcoast).

Also, maybe it's possible that you won't be able to jump after uninstalling the plugin...
In this case, simply re-bind the key: `bind "space" "+jump"`
