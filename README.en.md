<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         LANGUAGE                                          | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<div align="right">
  <a href="README.md">
    <img src="https://img.shields.io/badge/🇫🇷 Français-555555?style=for-the-badge" alt="Français"/>
  </a>
  <a href="README.en.md">
    <img src="https://img.shields.io/badge/🇬🇧 English-1e3a5f?style=for-the-badge" alt="English"/>
  </a>
</div>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          HEADER                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<h1 align="left">💥 MIPS32 Battleship Simulation</h1>

<p align="justify">
This project is an automated simulation of the Battleship game, written entirely in MIPS32 assembly. It was built as a pair project during the first year of the Computer Science BUT at IUT Robert Schuman. The code and its comments are written in French.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    TECHNOLOGIES                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## Technologies used

![MIPS Assembly](https://img.shields.io/badge/MIPS32%20Assembly-6E4C13?style=for-the-badge) ![MARS](https://img.shields.io/badge/MARS%20Simulator-1E3A5F?style=for-the-badge) ![Git](https://img.shields.io/badge/Git-F05032?logo=git&logoColor=white&style=for-the-badge)

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        ABOUT                                              | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 About the project

<p align="justify">
The program generates a 10 by 10 grid and places a fleet of ships on it at random. The computer then plays on its own. It fires at random cells until it hits a ship, then it uses a recursive hunting algorithm to sink it completely. The game ends when the whole fleet has been sunk.
</p>

<p align="justify">
Ships are placed horizontally or vertically, with a collision check so that they never overlap. When a shot hits a ship, the <b>traque</b> function recursively targets the neighbouring cells, up, down, left and right, until the ship is sunk.
</p>

<p align="justify">
After each shot, the grid is printed in the console as ASCII. A hit is shown as an X, a miss as a ~ and an unknown cell as a dot. At the end, the program displays the total number of shots needed to sink the whole fleet.
</p>

---

### The fleet:

| Letter | Ship | Size |
|:---:|---|:---:|
| A | Aircraft carrier | 5 cells |
| B | Battleship | 4 cells |
| C | Cruiser | 3 cells |
| S | Submarine | 3 cells |
| D | Destroyer | 2 cells |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          USAGE                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Running the project

<p align="justify">
The program runs with <a href="https://dpetersanderson.github.io/">MARS</a>, the MIPS simulator, which requires Java. Open the start.s file in MARS, assemble it with the Assemble button, then start it with the Run button. The game then plays out turn by turn in the MARS console.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTORS                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributors

Pair project built during the first year of the Computer Science BUT at IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)

</div>
