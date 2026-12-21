<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                         LANGUAGE                                          | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<div align="right">
  <a href="README.md">
    <img src="https://img.shields.io/badge/🇫🇷 Français-1e3a5f?style=for-the-badge" alt="Français"/>
  </a>
  <a href="README.en.md">
    <img src="https://img.shields.io/badge/🇬🇧 English-555555?style=for-the-badge" alt="English"/>
  </a>
</div>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                          HEADER                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
<h1 align="left">💥 MIPS32 Battleship Simulation</h1>

<p align="justify">
Ce projet est une simulation automatique du jeu de la Bataille Navale, écrite entièrement en assembleur MIPS32. Il a été réalisé en binôme lors de la première année du BUT Informatique à l'IUT Robert Schuman. Le code et ses commentaires sont rédigés en français.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                    TECHNOLOGIES                                           | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## Technologies utilisées

![MIPS Assembly](https://img.shields.io/badge/MIPS32%20Assembly-6E4C13?style=for-the-badge) ![MARS](https://img.shields.io/badge/MARS%20Simulator-1E3A5F?style=for-the-badge) ![Git](https://img.shields.io/badge/Git-F05032?logo=git&logoColor=white&style=for-the-badge)

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       À PROPOS                                            | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🧠 À propos du projet

<p align="justify">
Le programme génère une grille de 10 cases sur 10 et y place une flotte de bateaux au hasard. L'ordinateur joue ensuite seul. Il tire sur des cases aléatoires jusqu'à toucher un bateau, puis il utilise un algorithme de chasse récursif pour le couler entièrement. La partie se termine quand toute la flotte est coulée.
</p>

<p align="justify">
Les bateaux sont placés à l'horizontale ou à la verticale, avec une vérification des collisions pour qu'ils ne se chevauchent jamais. Quand un tir touche un bateau, la fonction <b>traque</b> vise récursivement les cases voisines, en haut, en bas, à gauche et à droite, jusqu'à ce que le bateau soit coulé.
</p>

<p align="justify">
Après chaque tir, la grille est affichée dans la console en ASCII. Une case touchée est représentée par un X, un tir dans l'eau par un ~ et une case encore inconnue par un point. À la fin, le programme affiche le nombre total de tirs nécessaires pour couler toute la flotte.
</p>

---

### La flotte :

| Lettre | Bateau | Taille |
|:---:|---|:---:|
| A | Porte-avions | 5 cases |
| B | Cuirassé | 4 cases |
| C | Croiseur | 3 cases |
| S | Sous-marin | 3 cases |
| D | Destroyer | 2 cases |

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                        UTILISATION                                        | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 🚀 Lancer le projet

<p align="justify">
Le programme se lance avec <a href="https://dpetersanderson.github.io/">MARS</a>, le simulateur MIPS, qui nécessite Java. Il faut ouvrir le fichier start.s dans MARS, l'assembler avec le bouton Assemble, puis le lancer avec le bouton Run. La partie se déroule ensuite tour par tour dans la console de MARS.
</p>

<!-- |-------------------------------------------------------------------------------------------| -->
<!-- |                                       CONTRIBUTEURS                                       | -->
<!-- |-------------------------------------------------------------------------------------------| -->
## 👥 Contributeurs

Travail réalisé en binôme dans le cadre de la première année du BUT Informatique à l'IUT Robert Schuman.

<div align="center">

[![rmax3iu](https://img.shields.io/badge/rmax3iu-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/rmax3iu)
[![AgentOutsiders](https://img.shields.io/badge/AgentOutsiders-1e3a5f?style=for-the-badge&logo=github&logoColor=white)](https://github.com/AgentOutsiders)

</div>
