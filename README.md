# HL2-AutoBhop (ABH)

<p align="left">
  <a href="https://steamcommunity.com/sharedfiles/filedetails/?id=3856576370">
    <img src="https://github.com/noa1mbot/HL2-AutoBhop/blob/main/banner.png" alt="AutoBhop Banner" width="67%">
  </a>
</p>

Auto-bunnyhop allows players to jump easier by holding the Space key.\
This variant is based on AFH-movement style and allows players to gain speed w/o having to move backwards.

100% vanilla movement. No overrides to game defaults and no velocity tweaks.

Script goes as a [Valve Server Plugin](https://developer.valvesoftware.com/wiki/Server_plugins) (VSP) module, built via third-party frameworks [Metamod:Source](https://developer.valvesoftware.com/wiki/Metamod_(Source)) and SourceMod, and uses their API symbols. It is not an SDK-mod or injection software!

### [ ⏩ Download ABH.zip (Latest)](https://github.com/noa1mbot/HL2-AutoBhop/releases/download/v1.0.4/ABH.7z)

## Installation
1) Download the [plugin](https://github.com/noa1mbot/HL2-AutoBhop/releases/download/v1.0.4/ABH.7z) and extract ZIP to any folder.
2) Double-click `AutoBhop_INSTALL.bat` to automatically mount the ABH mod.
3) Run the game.
4) Hold the **Space** key to auto-jump.
5) Toggle the plugin ON/OFF via the Workshop menu ([subscription](https://steamcommunity.com/sharedfiles/filedetails/?id=3856576370) still required).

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
Manage plugin settings through the console. Type `st_bhop 0` to disable auto-bunnyhop. Also, to keep your values after game quit, add necessary ones to your `autoexec.cfg` line by line, using this format: `setinfo st_bhop_afh 0`
| ConVar | Def. | Description |
| --- | --- | --- |
| **st_bhop** | 1 | Allows player jump automatically while holding jump button. |
| **st_bhop_allow_walk** | 1 | Makes standing bunnyhop more efficient. This method is based on `+walk` input. |
| **st_bhop_afh** | 1 | Enable AFH method (Accelerated Forward Hopping). |
| **st_bhop_allow_autouncrouch** | 1 | Allow auto-uncrouch while duck bunnyhopping. |

## UNINSTALL
Note that `AutoBhop_DELETE.bat` removes only the Metamod:Source loader plugin.
If you would like to fully remove ABH mod, so remove manually all folders **addons** from the HL2 episodes (hl2_complete / hl2 / episodic / ep2 / lostcoast).

Also, maybe it's possible (rare tho) that you won't be able to jump after uninstalling the plugin...
In this case, simply re-bind the key: `bind "space" "+jump"`
