# ChronoRunner (ChronoRun)

Prototype de *runner* 2D en **Odin** et **Raylib**, pensé autour d'un système de vagues/rounds et d'une mécanique de boucle temporelle (*time-loop*).

> ⚠️ **Statut** : en cours de développement (socle technique et boucle de round de base).

## Fonctionnalités actuelles

- **Moteur & rendu** : fenêtre 1200×600 (cible 200 FPS), caméra 2D avec zoom (`2.0`), système d'atlas et d'animations par spritesheet.
- **Menus** : menu principal via `raygui` (`Jouer` / `Quitter`).
- **Tilemaps & parallaxe** : génération procédurale de deux couches de tuiles `32×32` (arrière-plan en parallaxe et sol/sous-sol stratifié) avec *culling* des tuiles hors champ.
- **Joueur** : gravité, saut et *jump buffer* (`0.18s`).
- **Rounds & vagues** : planification chronologique d'ennemis (`ZombieRunner`) sur une durée cible, déplacement des vagues, suppression hors écran et réinitialisation de la map en fin de round.

## Architecture du dépôt

```text
.
├── main.odin              # Point d'entrée, initialisation fenêtre/atlas, boucle principale
├── menus/
│   └── menus.odin         # Menu principal (raygui)
├── engine/
│   ├── globalgs.odin      # État global du jeu (GlobalGameState)
│   ├── game.odin          # Mise à jour et rendu de la partie (GameUpdate / GameDraw)
│   ├── level.odin         # Gestion des rounds et planification des spawns
│   ├── player.odin        # Physique, contrôles et animation du joueur
│   ├── ennemy.odin        # Logique et rendu des ennemis (ZombieRunner)
│   ├── map.odin           # Tilemap, défilement parallaxe et culling caméra
│   ├── animations.odin    # Gestion des atlas et états d'animation
│   └── collisions.odin    # (À venir) Détection de collisions
├── levels/
│   └── levels0.odin       # Initialisation du niveau 0 et génération de la map
└── assets/                # Spritesheets, tilesets et fichiers Aseprite (.ase)
```

## Prérequis & compilation

- [Odin](https://odin-lang.org/) (avec le package `vendor:raylib` fonctionnel sur votre système).

Lancer le jeu depuis la racine du dépôt :

```bash
odin run .
```

Compiler un binaire :

```bash
odin build .
```

## Contrôles

- **Espace** : lancer le round (lorsque le niveau est en attente) / sauter.

## Roadmap

- [ ] Implémenter les collisions (`engine/collisions.odin`) et les états de défaite / *Game Over*.
- [ ] Intégrer la mécanique complète de *time-loop*.
- [ ] Ajouter de nouveaux types d'ennemis et de patterns.
- [ ] Enrichir le décor (props d'arrière-plan, variantes de tuiles) et l'audio.
- [ ] Finaliser les menus (`Options`, écran de fin de run) et le HUD.
