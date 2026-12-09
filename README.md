# CHARLIE TWO-TWO-FIVE

> Created in 72 hours for Mini Jam 225: Trains. 

An anonymous bomb threat hits Union Station while your partner is stuck in a 
post-shawarma washroom emergency! Question grumpy witnesses, find clues, 
solve puzzles, and corner the suspect! 

Built using Godot 4, Dialogue Manager 3, Piskel, Lospec. 

## Controls
- **WASD/Arrow Keys:** Move Player and Solve Puzzle
- **Hold Backspace/Delete:** Skip Cutscene
- **Space/Enter/I:** Interact and Next Dialogue

## Theme and Limitation

**Theme:** Trains. The entire investigation is set across Union Station, where 
questioning witnesses and finding a hidden item unlocks an incoming subway 
train with something suspicious on it.

**Limitation:** Control the Environment. Instead of defeating enemies directly 
or controlling the train, you change the environment around you to progress to 
the next level.

- Level One is gathering intel from witnesses and finding the hidden item for 
the arrival of the subway train itself, changing the station platform scene to 
open the path to the next level.
- Level Two is where you physically rearrange the bomb's environment to 
disarm it.
- Level Three is solving a maze to corner the suspect and arrest him. 

## Project Structure

**NOTE:** To respect the third-party assets licence and guidelines, 
the fonts, audio, art, and plugins have been `gitignore`'d in this 
repository.  Running this locally in Godot 4 without these files, will result 
in an error. To play the full build with all art and audio, check out the game 
on  **[itch.io](https://username-not-found-404.itch.io/charlie-two-two-five)**

Here is the project structure. 

```
.
├── addons
│   └── dialogue_manager/
├── Assets
│   ├── Characters
│   │   ├── NPC 1.png
│   │   ├── NPC 2.png
│   │   ├── NPC 3.png
│   │   ├── NPC 4.png
│   │   ├── NPC 5.png
│   │   ├── Police.png
│   │   └── Villain.png
│   ├── Cutscenes
│   │   ├── coffee.png
│   │   ├── copcar.png
│   │   ├── cuffs.png
│   │   ├── entrance.png
│   │   ├── guy-run.png
│   │   ├── hooded_guy.png
│   │   ├── partner.png
│   │   ├── subwaytrain.png
│   │   └── timer.png
│   ├── Fonts
│   │   ├── Pixelify_Sans
│   │   │   ├── PixelifySans-Bold.ttf
│   │   │   └── PixelifySans-Regular.ttf
│   │   └── Press_Start_2P
│   │       ├── OFL.txt
│   │       └── PressStart2P-Regular.ttf
│   ├── GUI
│   │   ├── GUI.png
│   │   └── Keyboard
│   │       ├── Action Buttons
│   │       │   ├── Del.png
│   │       │   ├── Enter.png
│   │       │   ├── SPACE.png
│   │       ├── Alphabets
│   │       │   ├── I.png
│   │       └── Movements
│   │           └── WASD.png
│   ├── Puzzle
│   │   └── time-bomb.png
│   ├── Tilesets
│   │   ├── city_tileset.png
│   │   ├── rail-tileset.png
│   │   └── tileset.tres
│   └── Trains
│       └── trains.png
├── DialogueBalloon
│   ├── balloon.gd
│   └── balloon.tscn
├── Dialogues
│   ├── cutscene1.dialogue
│   ├── cutscene2.dialogue
│   ├── cutscene3.dialogue
│   ├── cutscene4.dialogue
│   └── world1.dialogue
├── project.godot
├── Scenes
│   ├── about.tscn
│   ├── audio_manager.tscn
│   ├── controls.tscn
│   ├── cutscene_1.tscn
│   ├── cutscene_2.tscn
│   ├── cutscene_3.tscn
│   ├── cutscene_4.tscn
│   ├── fade.tscn
│   ├── hud.tscn
│   ├── main_menu.tscn
│   ├── npc.tscn
│   ├── player.tscn
│   ├── settings.tscn
│   ├── train.tscn
│   ├── villain.tscn
│   ├── world_1.tscn
│   ├── world_2.tscn
│   └── world_3.tscn
├── Scripts
│   ├── about.gd
│   ├── audio_manager.gd
│   ├── controls.gd
│   ├── cutscene_1.gd
│   ├── cutscene_2.gd
│   ├── cutscene_3.gd
│   ├── cutscene_4.gd
│   ├── fade.gd
│   ├── global.gd
│   ├── hud.gd
│   ├── main_menu.gd
│   ├── npc.gd
│   ├── player.gd
│   ├── settings.gd
│   ├── train.gd
│   ├── trash_bin.gd
│   ├── villain.gd
│   ├── world_1.gd
│   ├── world_2.gd
│   └── world_3.gd
├── Sounds
│   ├── Music
│   │   └── BGM.mp3
│   └── SFX
│       ├── blip.ogg
│       ├── clang.ogg
│       ├── click.ogg
│       ├── door.ogg
│       ├── footstep.ogg
│       └── train.mp3
└── Themes
	└── heading.tres

```

---

## Attribution
- **Tilesets & Trains:** urais, Kenney (Roguelike Modern City), Kaawan (Tiny Trains)
- **Character Base:** Richard Macedo
- **GUI & Keys:** JoyTree Studios, ZACKVOID
- **Palette & Fonts:** CC-12 by SomeRandomFrog (Lospec), Pixelify Sans, 
Press Start 2P
- **Cutscene Photography (Unsplash):** Martin Podsiad, Esteban Chinchilla, 
Tai's Captures, Tobias Reich, max im, unavailable parts, Luis Villasmil, 
Bartosz Palus, niu niu, Nauman Abdul Hafeez

## Audio
- **Music:** Andrii Poradovskyi (Pixabay)
- **SFX:** Kenney (RPG Audio & UI Audio), SoundsGoodMusic (Pixabay)