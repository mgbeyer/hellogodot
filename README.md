# Tetris – My First Godot Project

This project is my first small step into the world of **Godot** – essentially a "Hello World" project to get familiar with the engine, its editor, GDScript, and the general workflow of game development.

The game is a simple Tetris implementation with the following features:

- Classic seven-piece Tetris gameplay.
- Piece rotation and movement.
- Soft drop and hard drop.
- Next-piece preview.
- Line clearing with a flashing animation.
- Scoring, including bonuses for soft and hard drops.
- Progressive difficulty with increasing levels and falling speed.
- Pause and resume functionality.
- Persistent top-10 high-score list.
- Name entry for new high scores, including randomly generated humorous default names.

## Controls

| Key | Action |
|---|---|
| Left / Right Arrow | Move piece |
| Down Arrow | Soft drop |
| Up Arrow | Rotate piece |
| Space | Hard drop |
| P | Pause / Resume |

## High Score Storage

High scores are saved locally in a JSON file named `highscores.json`.

The file is stored in Godot's application data directory, using the `user://` path:

- **Windows:** `%APPDATA%\Godot\app_userdata\HelloTetris\highscores.json`
- **Linux:** `~/.local/share/godot/app_userdata/HelloTetris/highscores.json`

The file contains up to ten entries, sorted by score in descending order.

Example:

```json
[
    {
        "name": "TETRIMINATOR",
        "score": 12500
    },
    {
        "name": "BLOCKOB",
        "score": 9800
    },
    {
        "name": "LINE DANCER",
        "score": 7200
    }
]
```

The file is created automatically when the first qualifying high score is saved.

## What's Next?

The real goal, however, is to learn the ropes before moving on to something bigger.

My next project will be a proper retro-style platform game, inspired by the look and feel of classic 1980s games.

This little Tetris project is just the beginning!

## Version History

- **1.1** – Added persistent top-10 high-score list with player name entry and randomly generated default names.
- **1.0** – Initial version with basic Tetris gameplay and core features.