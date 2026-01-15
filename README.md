# Project 4 - Memory Game

Submitted by: **Sterling M**

**Memory Game** is an app that challenges users to find pairs of matching cards by flipping them over. Users select a board size, try to match all pairs, and can reset the game at any time for a new challenge.

Time spent: **4** hours spent in total

## Required Features

The following **required** functionality is completed:

- [x] App loads to display a grid of cards initially placed face-down:
  - Upon launching the app, a grid of cards is visible.
  - Cards are facedown to indicate the start of the game.
- [x] Users can tap cards to toggle their display between the back and the face: 
  - Tapping on a facedown card flips it to reveal the front.
  - Tapping a second card that is not identical flips both back down.
- [x] When two matching cards are found, they both disappear from view:
  - Logic checks if two tapped cards match.
  - If they match, both cards disappear from the grid.
  - If they don't match, they return to the facedown position.
- [x] User can reset the game and start a new game via a button:
  - A button allows users to reset the game.
  - This button shuffles the cards and resets any game-related state.

The following **optional** features are implemented:

- [x] User can select number of pairs to play with (at least 2 unique values like 2 and 4).
  * User can choose between three board sizes (Small, Medium, Large) with different pair counts.
- [x] App allows for user to scroll to see pairs out of view.
  * The game board uses a ScrollView so users can scroll if all cards do not fit on screen.
- [x] Add any flavor you’d like to your UI with colored buttons or backgrounds, unique cards, etc. 
  * The UI includes colored buttons, board size picker, and animated card flips for enhanced visual appeal.

The following **additional** features are implemented:

- [x] Animated transitions for card flipping and matching.
- [x] Dynamic grid layout based on board size.
- [x] Symbols use a variety of animal emojis for fun and engagement.

## Video Walkthrough

Here's a walkthrough of implemented user stories:

![Demo GIF](Project_4.gif)

## Notes

Describe any challenges encountered while building the app.

- Managing card state and interactions when flipping and matching.
- Ensuring smooth animations and proper UI updates.
- Designing the grid layout to be responsive for different board sizes.

## License

    Copyright 2025 Sterling M

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
