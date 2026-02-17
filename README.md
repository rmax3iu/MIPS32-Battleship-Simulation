# 🚢 MIPS32 Battleship Simulation

> **Note:** This is a 1st-year computer science university project. The code comments are written in French, but the documentation below is in English.

## 📌 About The Project
This project is an automated simulation of the classic game **Battleship** (Bataille Navale), written entirely in **MIPS32 Assembly**. 

The program dynamically generates a 10x10 grid, randomly places a fleet of ships, and simulates a game where the computer fires randomly until it hits a target. Once a ship is hit, the program uses a **recursive hunting algorithm** to track and sink the rest of the ship.

### ✨ Key Features
* **Randomized Ship Placement:** Ships are placed randomly across the grid (horizontally or vertically) with collision detection.
* **Recursive Targeting (`traque`):** When a random shot hits a ship, the algorithm recursively targets adjacent cells (Up, Down, Left, Right) to sink it efficiently.
* **ASCII Visualization:** The grid is printed to the console after each move, displaying hits (`X`), misses (`~`), and unrevealed waters (`.`).
* **Game Statistics:** Calculates and displays the total number of shots required to sink the entire fleet.

## 🛠️ Built With
* **MIPS32 Assembly**
* Tested and run on standard MIPS simulators (MARS / QtSpim).

## 🚀 How to Run
To execute this code, you will need a MIPS emulator like **MARS (MIPS Assembler and Runtime Simulator)** or **QtSpim**.

1. Download and open your preferred MIPS emulator.
2. Open the `start.s` file in the emulator.
3. **Assemble** the code.
4. **Run** the program. 
5. Check the standard output console to watch the game unfold step-by-step!

## 🚢 Fleet Composition
The program places the standard Battleship fleet:
- `A` - Aircraft Carrier (Size: 5)
- `B` - Battleship (Size: 4)
- `C` - Cruiser (Size: 3)
- `S` - Submarine (Size: 3)
- `D` - Destroyer (Size: 2)