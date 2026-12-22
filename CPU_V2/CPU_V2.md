# Mini CPU

64 registres de code

15 registres CPU

## Liste des opérations

## Instructions réelles (opcode propre)
 
- **SYSTÈME** : NOP, HLT
- **ALU** : ADD, SUB, NOR, AND, XOR, RSH
- **IMMÉDIAT** : LDI, ADI
- **MÉMOIRE** : LOD, STR
- **SAUTS** : JMP, BRH, CAL, RET
 
## Pseudo-instructions (traduites par l'assembleur)
 
- **ALU** : CMP, MOV, LSH, NOT, NEG
- **IMMÉDIAT** : INC, DEC
 
## Syntaxes
 
### Système
 
#### NOP
 
- Ne fait rien, remplit la ligne du code machine de zero
 
#### HLT
 
- Stop la clock
 
### Opérations d'ALU
 
- `Ri` : registre de destination (écrit)
- `Rj` et `Rk` : registres opérés
 
**Exemple avec SUB :**
 
`SUB Rj Rk Ri`  
 
Dans `Ri`, on calcule `Rj - Rk`
 
#### RSH
 
- fait un decalage à droite bit à bit de la valeur du registre
- Syntaxe : RSH Ri
 
**Exemple**
 
`RSH R1`
 
Si R1 = 00100100, au coup de clock suivant, R1 = 00010010
 
### Immédiat
 
#### LDI
 
- Permet de mettre une valeur dans un registre du `Reg File`
- Syntaxe : LDI Ri A
 
- `Ri` : registre écrit  
- `A` : nombre en décimal (<256)
 
#### ADI
 
- Permet d'ajouter une valeur à un registre du `Reg File`
- Syntaxe : ADI Ri A
 
- `Ri` : registre écrit  
- `A` : nombre en décimal
 
### Mémoire
 
#### LOD
 
- ecri la valeur d'un registre `data memory` dans un registre CPU
- Syntaxe : LOD Ri Rj A
- Ecrit dans `Rj` la valeur de la `data memory` situee a l'adresse `Ri + A`
 
- `Ri` : registre qui contient l'adresse de base (lu)
- `Rj` : registre CPU de destination (écrit)
- `A` : offset, nombre en décimal (<16), optionnel (0 si absent)
 
**Exemple : Lire l'adresse 12**
 
`LDI R1 10`  
`LOD R1 R2 2`  
 
Met dans R2 la valeur stockee a l'adresse 10 + 2 = 12 de la `data memory`
 
#### STR
 
- Ecrit la valeur d'un registre CPU dans la `data memory` 
- Syntaxe : STR Ri Rj A
- A un ofset
- Ecrit la valeur de `Rj` dans la `data memory` a l'adresse `Ri + A`
 
- `Ri` : registre qui contient l'adresse de base (lu)
- `Rj` : registre CPU dont la valeur est stockee (lu)
- `A` : offset, nombre en décimal (<16), optionnel (0 si absent)
 
**Exemple : Ecrire 42 a l'adresse 12**
 
`LDI R1 10`  
`LDI R2 42`  
`STR R1 R2 2`  
 
Met 42 a l'adresse 10 + 2 = 12 de la `data memory`
 
### Sauts
 
#### JMP 
 
- Permet de mettre une valeur dans le program counter pour pouvoir faire des boucles
- Syntaxe : JMP A
 
- `A` : nombre en décimal (<1024)
 
#### BRH
 
- permet de jump si une condition est vrai
- les conditions sont:
  - zero `(=)` : si le derniere resultat de l'ALU est zero `(A=B)`
  - notzero `(!=)` : si le dernier resultat de l'ALU n'est pas zero `(A!=B)`
  - carry `(>=)` : si le derniere resultat de l'ALU est un overflow `(A>=B)`
  - notcarry `(<)` : si le derniere resultat de l'ALU n'est un overflow `(A<B)`
 
- Syntaxe : BRH setting A
 
- `A` : nombre en décimal (<1024)
 
#### CAL
 
- Permet de faire des appels de code entre deux instruction
- Syntaxe : CAL value
- Value peut etre un nombre decimal ou un label
 
**Exemple : Appelle l'instruction ADI**
 
`     CAL .add`  
`.add ADI R1 1`  
 
Fait plus 1 au registre R1
 
#### RET
 
- Permet de retourne a l'adresse du precedent appel
- Se place obligatoirement a la fin d'une declaration avec un label
- Syntaxe : RET
 
**Exemple : Syntaxe**
 
`     CAL .add`  
`.add ADI R1 1`  
`     RET`  
 
Reviens a l'adresse du CAL un fois l'addition faite
 
### Pseudo-instructions ALU
 
#### CMP
 
- permet de comparer deux registres
- Syntaxe : CMP Rj Rk
- C'est equivalent a `SUB Rj Rk Ri` avec Ri egale a R0
 
**Exemple : Branch to 7 if R1 < R2**
 
`CMP R1 R2`  
`BRH < 7`  
 
Met le program counter a 7 si R1 < R2
 
#### MOV
 
- Permet de deplacer un registre cpu d'une adresse a une autre
- Syntaxe : MOV R2 R8
 
#### LSH
 
- fait un decalage à gauche bit à bit de la valeur du registre
- Syntaxe : LSH Ri
 
**Exemple**
 
`LSH R1`
 
Si R1 = 00100100, au coup de clock suivant, R1 = 01001000
 
#### NOT
 
- Permet de calculer la negation d'un registre
- Syntaxe : NOT Ri Rj
- Ecrit ¬Ri dans Rj 
 
#### NEG
 
- Permet de rendre une valeur nagative
- Syntaxe : NEG Ri Rj
- Ecrit -Ri dans Rj
 
### Pseudo-instructions immédiat
 
#### INC
 
- Permet de d'ajouter 1 à un registre
- Syntaxe : INC Ri
 
#### DEC
 
- Permet retrancher 1 à un registre
- Syntaxe : DEC Ri
 