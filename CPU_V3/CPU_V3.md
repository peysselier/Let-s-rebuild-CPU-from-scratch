# CPU_V3

Processeur 8 bits, instructions sur 16 bits

ROM de 1024 instructions

15 registres CPU de 8 bits (`R1` à `R15`), plus `R0` qui vaut toujours 0

65536 registres de données de 8 bits (64 Kio), divisés en 256 blocs de 256

Les commentaires commencent par `//`, `#` ou `;` : le reste de la ligne est ignoré

## Liste des opérations

### Instructions réelles (opcode propre)
 
- **[SYSTÈME](#système)** : NOP, HLT
- **[ALU](#opérations-dalu)** : ADD, SUB, NOR, AND, XOR, RSH
- **[IMMÉDIAT](#immédiat)** : LDI, ADI
- **[MÉMOIRE](#mémoire)** : LOD, STR, BNK
- **[SAUTS](#sauts)** : JMP, BRH, CAL, RET
 
### Pseudo-instructions (traduites par l'assembleur)
 
- **[ALU](#pseudo-instructions-alu)** : CMP, MOV, LSH, NOT, NEG
- **[IMMÉDIAT](#pseudo-instructions-immédiat)** : INC, DEC
 
## Syntaxes
 
### Système
 
#### NOP
 
- Ne fait rien, remplit la ligne du code machine de zéros
 
#### HLT
 
- Arrête la clock
 
### Opérations d'ALU
 
- `Rs1` et `Rs2` : registres opérés (lus)
- `Rd` : registre de destination (écrit)
 
**Exemple avec SUB :**
 
`SUB Rs1 Rs2 Rd`  
 
Dans `Rd`, on calcule `Rs1 - Rs2`
 
#### RSH
 
- Décale d'un bit vers la droite la valeur du registre
- Syntaxe : RSH Rs [Rd]
- Écrit le résultat dans `Rd`, optionnel (`Rs` si absent)
 
**Exemple**
 
`RSH R1`
 
Si R1 = 00100100, au coup de clock suivant, R1 = 00010010
 
### Immédiat
 
#### LDI
 
- Permet de mettre une valeur dans un registre du `Reg File`
- Syntaxe : LDI Rd A
 
- `Rd` : registre écrit  
- `A` : nombre en décimal (de -128 à 255)
 
#### ADI
 
- Permet d'ajouter une valeur à un registre du `Reg File`
- Syntaxe : ADI Rd A
 
- `Rd` : registre lu puis écrit (`Rd = Rd + A`)  
- `A` : nombre en décimal (de -128 à 255)
 
### Mémoire
 
#### LOD
 
- Écrit la valeur d'un registre de la `data memory` dans un registre CPU
- Syntaxe : LOD Rs Rd [A]
- Écrit dans `Rd` la valeur de la `data memory` située à l'adresse `Rs + A`
 
- `Rs` : registre qui contient l'adresse de base (lu)
- `Rd` : registre CPU de destination (écrit)
- `A` : offset, nombre en décimal (<16), optionnel (0 si absent)
 
**Exemple : Lire l'adresse 12**
 
`LDI R1 10`  
`LOD R1 R2 2`  
 
Met dans R2 la valeur stockée à l'adresse 10 + 2 = 12 de la `data memory`
 
#### STR
 
- Écrit la valeur d'un registre CPU dans la `data memory`
- Syntaxe : STR Rs1 Rs2 [A]
- Écrit la valeur de `Rs2` dans la `data memory` à l'adresse `Rs1 + A`
 
- `Rs1` : registre qui contient l'adresse de base (lu)
- `Rs2` : registre CPU dont la valeur est stockée (lu)
- `A` : offset, nombre en décimal (<16), optionnel (0 si absent)
 
**Exemple : Écrire 42 à l'adresse 12**
 
`LDI R1 10`  
`LDI R2 42`  
`STR R1 R2 2`  
 
Met 42 à l'adresse 10 + 2 = 12 de la `data memory`

#### BNK

- Permet d'accéder aux 65536 registres de données, divisés en 256 blocs de 256 registres
- Choisit le bloc utilisé par les `LOD` et `STR` suivants, jusqu'au prochain `BNK`
- Syntaxe : BNK A

- `A` : numéro du bloc, nombre en décimal (de 0 à 255)
 
### Sauts
 
#### JMP 
 
- Met une valeur dans le program counter, par exemple pour faire des boucles
- Syntaxe : JMP A
 
- `A` : nombre en décimal (<1024) ou label
 
#### BRH
 
- Permet de sauter si une condition est vraie
- Les conditions sont :
  - zero `(=)` : si le dernier résultat de l'ALU est zéro `(A=B)`
  - notzero `(!=)` : si le dernier résultat de l'ALU n'est pas zéro `(A!=B)`
  - carry `(>=)` : si la dernière opération de l'ALU a produit une retenue `(A>=B)`
  - notcarry `(<)` : si la dernière opération de l'ALU n'a pas produit de retenue `(A<B)`
 
- Syntaxe : BRH setting A
 
- `setting` : un symbole (`=`, `!=`, `>=`, `<`), un nom (`zero`, `notzero`, `carry`, `notcarry`) ou son abréviation (`z`, `nz`, `c`, `nc`)
- `A` : nombre en décimal (<1024) ou label (un label commence par un point, par exemple `.boucle`)

**Les flags**

- Les flags changent avec ADD, SUB, NOR, AND, XOR, RSH, ADI et les pseudo-instructions
- Ils ne changent pas avec NOP, HLT, LDI, LOD, STR, BNK, JMP, BRH, CAL et RET
- `>=` et `<` comparent des nombres non signés (0 à 255) : -5 est vu comme 251
 
#### CAL
 
- Appelle un sous-programme : enregistre l'adresse de l'instruction suivante, puis saute à `A`
- Jusqu'à 15 appels peuvent être imbriqués
- Syntaxe : CAL A
 
- `A` : nombre en décimal (<1024) ou label
 
**Exemple : Appeler le sous-programme `.add`**
 
`     CAL .add`  
`     HLT`  
`.add ADI R1 1`  
`     RET`  
 
Ajoute 1 au registre R1, puis s'arrête
 
#### RET
 
- Retourne à l'instruction qui suit le dernier `CAL`
- Se place à la fin d'un sous-programme appelé avec `CAL`
- Syntaxe : RET
 
**Exemple : Syntaxe**
 
`     CAL .add`  
`     HLT`  
`.add ADI R1 1`  
`     RET`  
 
Revient à l'instruction qui suit le `CAL` (ici `HLT`) une fois l'addition faite. Sans le `HLT`, le programme continuerait dans `.add` et ferait l'addition une deuxième fois
 
### Pseudo-instructions ALU
 
#### CMP
 
- Permet de comparer deux registres
- Syntaxe : CMP Rs1 Rs2
- Équivalent à `SUB Rs1 Rs2 R0` : seuls les flags sont modifiés
 
**Exemple : Sauter à l'adresse 7 si R1 < R2**
 
`CMP R1 R2`  
`BRH < 7`  
 
Met le program counter à 7 si R1 < R2
 
#### MOV
 
- Copie la valeur d'un registre CPU dans un autre
- Syntaxe : MOV Rs Rd
- Écrit `Rs` dans `Rd`
 
#### LSH
 
- Décale d'un bit vers la gauche la valeur du registre
- Syntaxe : LSH Rs [Rd]
- Écrit le résultat dans `Rd`, optionnel (`Rs` si absent)
 
**Exemple**
 
`LSH R1`
 
Si R1 = 00100100, au coup de clock suivant, R1 = 01001000
 
#### NOT
 
- Inverse tous les bits d'un registre
- Syntaxe : NOT Rs Rd
- Écrit ¬Rs dans Rd
 
#### NEG
 
- Calcule l'opposé d'une valeur (complément à 2)
- Syntaxe : NEG Rs Rd
- Écrit -Rs dans Rd
 
### Pseudo-instructions immédiat
 
#### INC
 
- Permet d'ajouter 1 à un registre
- Syntaxe : INC Rd
 
#### DEC
 
- Permet de retrancher 1 à un registre
- Syntaxe : DEC Rd