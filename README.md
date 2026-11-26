# DCS SRS More Expansion Radios
SRS++ is a small extension to DCS Simple Radio Standalone (SRS) that adds additional expansion radios to aircraft with restrictive built-in radios (mostly Russian helicopters).
This mod ensures that such aircraft would have at least two radios that are freely tunable in the VHF and UHF range, so that they can more easily participate in missions with other aircraft.

Compatible with SRS 2.4.0.0 and up.

## List of Aircraft
| Aircraft | Radios Added |
|----------|--------------|
| CH-47F  | 1 * V/UHF |
| Ka-50   | 2 * V/UHF |
| Ka-50-3 | 2 * V/UHF |
| Mi-24P  | 2 * V/UHF |
| Mi-8MT  | 2 * V/UHF |

## Installation
1. Download this repository [as a ZIP file](https://github.com/omltcat/DCS-SRS-Expansion/archive/refs/heads/master.zip).
2. Extract and put the `SRS++` folder under `Saved Games\DCS\Mods\Aircraft\` (create the `Aircraft` folder if it does not exist).

You must ensure proper folder structure. `SRS++` is under `Aircraft`, and it should contain the folder `SRS`. Do not put the `SRS` folder directly under `Aircraft`.

## Usage
Expansion Radios must be enabled on both your SRS client and the SRS server you connect to.
If it is turned off on the server, you need to contact its administrator.
The server does not need to install this mod.

Once in cockpit, click `Toggle Radio Overlay` in the SRS client window to tune these additional radios. 

## How it Works
SRS++ does not modify any existing DCS modules or SRS installation. It only leverages how SRS works: on DCS startup, SRS scans the `Mods\Aircraft` folder, in case any mod aircraft has specific SRS configs defined. This mod presents as such an "aircraft" to SRS, only that it contains configs for other aircraft that SRS will read and apply. 

This way it will pass integrity checks and persist through DCS and SRS updates.

## Feedback
If you want to see additional aircraft supported or encounter any problems, please [open an issue](https://github.com/omltcat/DCS-SRS-Expansion/issues).