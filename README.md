# HL2-AutoBhop (ABH)
Auto-bunnyhop allows the player jump easier by holding the Space button.\
This variant is based on AFH-movement style and allows the player gain the speed w/o necessary to move backwards.

Script goes as a [VSP](https://developer.valvesoftware.com/wiki/Server_plugins) extension that built via third-party frameworks [Metamod:Source](https://developer.valvesoftware.com/wiki/Metamod_(Source)) and SourceMod, and uses their API symbols.

## Installation
1) Double-click `AutoBhop_INSTALL.bat` to automatically install ABH mod into your game directory.
2) Run the game.
3) Hold the Space bar to auto-bunnyhop.

If you don't want to run `AutoBhop_INSTALL.bat` or if this installation faced issues, you can install the mod manually. Simply copy the Half-Life 2 folder and merge with the same existing folder in your game directory: `X:\SteamLibrary\steamapps\common\Half-Life 2`
<details>
  
<summary><b>Show contents...</b></summary>

After installation, you will get the new folder **addons** in the game directory:
- `..\Half-Life 2\hl2_complete\addons\sourcemod\plugins\sm_bhop.smx`
- `..\Half-Life 2\hl2\addons\..`
- `..\Half-Life 2\episodic\addons\..`
- `..\Half-Life 2\ep2\addons\..`
- `..\Half-Life 2\lostcoast\addons\..`
</details open>

## ConVars
Use base command `st_bhop 0` to disable auto-bunnyhop.

- **st_bhop** 					— Allows player jump automatically while holding jump button (def. "1").
- **st_bhop_allow_walk**		— Makes standing bunnyhop more efficient. This method is based on +walk input (def. "1").
- **st_bhop_afh** 				— Enable AFH method (Accelerated Forward Hopping) (def. "1").
- **st_bhop_allow_autouncrouch** — Allow auto-uncrouch while duck bunnyhopping (def. "1").

## UNINSTALL
Note that, `AutoBhop_DELETE.bat` removes only the Metamod:Source loader plugin.
If you would like to fully remove ABH mod, manually remove all folders **addons** from any HL2 base mod (hl2_complete / hl2 / episodic / ep2 / lostcoast).

Also, it's possible that you won't be able to jump after the plugin uninstalling.
In this case, simply re-bind the key: bind "space" "+jump"
