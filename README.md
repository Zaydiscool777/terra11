this is a remake of sokoban, in lua.

----------------------------------------

to structure how the game would work, i used puzzlescript as a reference,
since i have used it before, and thought it was stable enough.

so, levels are turned into a set of objects with their positions as keys for the grid table.
when the player presses a key, the player object's direction is set.
then some pattern matching happens for the rules to set the directions, and there are no more patterns to check.
finally, the directions are used to update the objects' positions, making sure to check the layers of objects for collision.

in the future, i can add having multiple levels, and maybe even a level select.
for now however, i do have a simple undo system.

How to play:
- make sure you have love installed (as in love2d, the game engine for lua)
- install the release from github
- `unzip` the file
- `love` the directory (e.g. `love .` if it is the current working directory)

Controls:
- up, down, left, and right arrow keys to move
- holding does not repeat a move
- z to undo (there is no redo-ing!)
- os method (as in gui, not `kill`) to quit (or you can just win!)

speaking of winning, to win, you must
have all the boxes (the squares) on targets (the tiny circles).
multi-push is not available.

----------------------------------------

![initial state](image.png)

this was a previous version of the game:

![scary](1indexing.png)
