# Magical-Drop
Implementing “magical drop” in assembly language


Easy Features
Easy features do not typically require significant changes to existing code or data structures. Instead,
they are mostly “adding on” to your program. The easy features below are numbered so that you can
refer to them by their number in the preamble.
1. Implement row advancement with a timer, so that new rows of bubbles periodically push down
from the top automatically.
2. Assuming that row advancement has been implemented, have the speed of row advancement
increase gradually over time, or after the player clears a certain number of bubbles.
3. Allow the player to select Easy, Medium or Hard mode before the game, and adjust the game
speed (row advancement rate) based on their choice.
4. When the player has reached the “game over” condition, display a Game Over screen in pixels
on the screen. Restart the game if a “retry” option is chosen by the player. Retry should start a
brand new game (no state is retained from previous attempts).
5. Add sound effects for different conditions like grabbing bubbles, throwing bubbles, removing
matched bubbles, triggering chain reactions, and the game over condition.
6. If the player presses the keyboard key p, display a “Paused” message on screen until they press
p a second time, at which point the original game will resume.
7. Assuming that you’ve implemented the score feature (see the hard features below) and the ability
to start a new game (see easy features), track and display the highest score so far.
Copyright © 2026 Steve Engels and Mario Badr
Preparing for the Final Demonstration 19
8. Assuming the player score display has been implemented (see the hard features below), and row
advancement is implemented (see easy features), update the display number of rows left whenever
a new row is placed. Make sure that the game over screen is triggered when the rows left reaches
0.
9. Have a panel above the top row that displays a preview of the next row of bubbles that will
appear.


Hard Features
Hard features require more substantial changes to your code. This may be due to significant changes
to existing code or adding a significant amount of new code. The hard features below are numbered so
that you can refer to them by their number in the preamble.
1. Add a second playing field that is controlled by a second player using different keys.
2. Flood-fill check (horizontally and vertically) to remove all connected same-coloured bubbles after
the initial match-3.
3. Apply gravity so unsupported bubbles float upwards.
4. Random check on newly generated rows to ensure new rows are not generated already having
match-3’s.
5. If gravity causes new matches, repeat the matching and removal process until no matches remain
(chain reactions).
6. Draw an animation on the current player’s column position to help in aiming the throw, such as
a dotted line that flashes on and off.
7. Track and display the player’s score, which is based on the current difficulty, how many bubbles
have been cleared so far, and chain-reaction depth. This score needs to be displayed in
pixels, not on the console display.
8. Implement additional bubble types or colours beyond the base four (e.g. special patterned bubbles, extra colours at higher difficulties).
9. Add animations to several elements of your game (bubbles disappearing, chain reactions cascading,
win or lose conditions, etc).
10. Create menu screens for things like difficulty selection, speed, a score board of high scores, etc
(assumes you have completed at least one of those hard features).
11. Play background theme music in the background while playing the game.
12. Have special bubbles that randomly appear in the playfield and do something unique when
matched (e.g. they destroy an entire column regardless of colour, or clear all bubbles of one
colour).
13. Add a powerup of some kind that is activated on certain conditions (e.g., when you trigger a
chain reaction of 3 or more stages, or after you clear 50 bubbles). Each powerup would be its
own easy or hard feature and would be classified according to the TA’s discretion.
