# VR Sandbox

A physics sandbox for VR (Meta Quest) made with **Godot 4.8**. You get two hands
you control with the controllers and a room of toys to grab, throw and stack. There
are also pistols and shootable Talking Ben targets. Without a headset the game runs
as a **PC VR simulator**, controlled with mouse and keyboard.

## Play / keep working on it on another PC

1. Download **Godot 4.8 (standard, not .NET)** from https://godotengine.org/download
2. Clone this repo, open Godot, click **Import** and pick `vr_sandbox/project.godot`.
3. Press **F5** to run it. With no headset connected it starts the PC simulator.

### PC simulator controls
| Input | Action |
|---|---|
| Mouse | look |
| WASD / Shift | walk / run |
| Left click (hold) | right hand grab (it pulls what the crosshair points at) |
| Right click (hold) | left hand grab |
| Let go while flicking the mouse | throw |
| E / Q | throw what the right / left hand holds |
| Holding a gun | it stays in your hand; each click shoots |
| Scroll | hand reach |
| Grenade | grab it, then let go (or E / Q) to throw; it explodes 2.5 s later |
| F / G / B / R | spawn toy / spawn grenade / spawn Ben / reset |
| Esc | free the mouse |

### VR controls
Grip or trigger grabs and throws. Guns: hold with grip, shoot with trigger.
Grenades arm when you let go of them, then explode and set off any grenades near them.
A/X spawns a toy, B/Y resets, the left stick moves and the right stick snap-turns.

### Phone (Android) controls
Drag on the left side to walk with the joystick, and drag anywhere else to look.
Aim the **+** at something and hold **GRAB RIGHT** or **GRAB LEFT**. To use a gun,
tap GRAB again to shoot. THROW throws what you're holding. TOY, GRENADE and BEN
spawn things, and RESET puts everything back.
Build it with the **Phone** export preset (no Gradle needed) and install it with `adb install -r`.

## Building for Quest
1. In Godot open **Editor > Editor Settings > Export > Android** and set the Java SDK
   (OpenJDK 17) and Android SDK paths. The menu item **Project > Setup Android Build...**
   can also download both for you.
2. **Project > Install Android Build Template...**
3. **Project > Export > Quest** and export the APK. The OpenXR vendors plugin
   (`addons/godotopenxrvendors`) is already included.
4. Install it with `adb install -r VRSandbox.apk`. The Quest needs Developer Mode on.

## Files
- `vr_sandbox/main.gd`: world, toys, guns, shooting, PC simulator
- `vr_sandbox/hand.gd`: hand model, finger animation, grabbing/throwing, movement
- `vr_sandbox/target.gd`: shootable model targets
- `vr_sandbox/touch_ui.gd`: on-screen phone controls
- `vr_sandbox/grenade.gd`: grenade fuse, blinking and beeping (the explosion is in main.gd)
- `vr_sandbox/models/`: the Ben model (a third-party fan model downloaded separately)
