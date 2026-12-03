# Godot 2D prototype

A Godot 4.5 prototype for 2D player movement, jumping and respawning. The player script also creates stationary clones.

Open [project.godot](project.godot) in Godot 4.5 and run the project. The project defines `left`, `right`, `jump` and `respawn` input actions. Check the project input map for the key bindings.

## Source and exports

- [main.tscn](main.tscn) contains the player, camera and tile map.
- [character_body_2d.gd](character_body_2d.gd) implements movement and reset behavior.
- [addons](addons) contains editor add-ons included in this snapshot.
- [index.html.zip](index.html.zip) is the preserved ZIP export. Use the Godot project to edit the game.
