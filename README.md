# SnakeOdin

A minimal Snake game written in Odin using raylib. A small personal showcase of grid-based movement, input handling, and a fixed-step game loop.

## Features

- Green snake and randomly placed food on a 20 × 20 grid.
- The snake grows when it eats food.
- Movement updates at 10 steps per second, with rendering capped at 60 FPS.
- Self-collision ends the game and closes the window.

## Run

Install the Odin compiler and its platform prerequisites, and make sure `odin` is available on your PATH. The project uses Odin's bundled `vendor:raylib` package.

From the project root:

```sh
odin run src
```

To compile without launching:

```sh
odin build src
```

## Controls

Use the **arrow keys** to steer. Immediate 180-degree turns are blocked. Close the window to quit.

## Source

- `src/main.odin` — window setup and main loop.
- `src/game.odin` — game state, input, and movement updates.
- `src/snake.odin` — snake segments, directions, and rendering.
- `src/food.odin` — food placement and rendering.
- `src/draw.odin` — rectangle drawing helper.

## Current scope

This is a minimal implementation: wall collisions and screen wrapping are not implemented, so the snake can move off-screen. There is no score display or restart screen yet; run the game again after a self-collision.
