# Let's rebuild CPU from scratch

Ce projet a pour objectif d'explorer les fondements de l'informatique en reconstruisant un processeur complet à partir de portes logiques élémentaires.

## Objectifs du projet

- Comprendre en profondeur le fonctionnement interne d'un CPU.
- Maîtriser l'agencement des composants (ALU, Registres, Unité de contrôle, PC).
- Apprendre à concevoir des circuits logiques modulaires et réutilisables.

## Logiciel utilisé

L'intégralité du projet est conçue avec Logisim-evolution 4.1.0. C'est un outil puissant et pédagogique qui permet de simuler des circuits numériques complexes et de créer des sous-circuits personnalisés pour une conception hiérarchique.

**Téléchargement** :

- https://github.com/logisim-evolution/logisim-evolution

## Modèles utilisés

Ce projet s'appuie sur des tutoriels issus de Minecraft. Cette approche permet de visualiser concrètement la structure détaillée des composants avant de les reconstruire dans Logisim-evolution.

## Les différentes architectures

### CPU_V1

[![Schéma du CPU_V1](docs/img/architecture_CPU_V1.png)](CPU_V1/CPU_V1.md)

L'architecture de ce processeur est basée sur la vidéo de **V2F** :

- https://www.youtube.com/watch?v=8iLduIDZVE4&t=4s

C'est un premier processeur 8 bits, volontairement simple :

- **Mémoire** : 15 registres de 8 bits et 64 lignes de programme de 16 bits, sans mémoire de données.
- **12 instructions** : 8 opérations d'ALU, plus `LOAD`, `HALT`, `JUMP` et `JUMPIF` (saut si le dernier résultat vaut 0).

La liste complète des instructions est dans [CPU_V1.md](CPU_V1/CPU_V1.md).

### CPU_V2

[![Schéma du CPU_V2](docs/img/architecture_CPU_V2.png)](CPU_V2/CPU_V2.md)

L'architecture de ce processeur est basée sur les vidéos de **mattbatwings** :

- https://www.youtube.com/playlist?list=PL5LiOvrbVo8nPTtdXAdSmDWzu85zzdgRT

Par rapport à CPU_V1, on lui ajoute :

- **Une mémoire de données** : 256 registres de 8 bits, accessibles avec `LOD` et `STR`.
- **Des sous-programmes** : `CAL` et `RET`, avec une pile de 15 appels imbriqués.
- **Plus de conditions et un meilleur assembleur** : 4 conditions de saut avec `BRH`, des labels et des pseudo-instructions (`CMP`, `MOV`, `INC`...).

La liste complète des instructions est dans [CPU_V2.md](CPU_V2/CPU_V2.md).

### CPU_V3

[![Schéma du CPU_V3](docs/img/architecture_CPU_V3.png)](CPU_V3/CPU_V3.md)

L'idée est de pousser au maximum CPU_V2 en reprenant son architecture. On lui ajoute :

- **Plus de mémoire de données** : 65536 registres de 8 bits (64 Kio), contre 256 dans CPU_V2.
- **Une nouvelle instruction, `BNK`** : elle choisit lequel des 256 blocs de 256 registres est utilisé par les `LOD` et `STR` suivants. Le numéro du bloc est gardé dans un registre dédié et forme les 8 bits de poids fort de l'adresse.
- **Plus de place pour le programme** : une ROM de 1024 instructions, contre 64 dans CPU_V2.
- **Un assembleur amélioré** : il accepte les commentaires et génère un fichier hexadécimal à charger directement dans la ROM de Logisim-evolution.

La liste complète des instructions est dans [CPU_V3.md](CPU_V3/CPU_V3.md).

#### Lancer un programme

1. Écrire le programme dans `fichier.txt`, à côté de l'assembleur.
2. Lancer l'assembleur avec Python : il crée `programme_hex.txt`.
3. Dans Logisim-evolution, faire un clic droit sur la ROM, choisir « Charger l'image… », puis `programme_hex.txt`.
4. Appuyer sur le bouton `rst`, puis démarrer l'horloge.
