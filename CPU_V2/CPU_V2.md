# Mini CPU

64 registres de code

15 registres CPU

## Liste des opérations

- **ALU** : ADD, SUB, NOR, AND, XOR, RSH, ADI, INC, DEC
- **CODE** : LDI, JMP, HLT

---

## Syntaxes

### Opérations d'ALU

- `Ri` : registre de destination (écrit)
- `Rj` et `Rk` : registres opérés

**Exemple avec SUB :**

`SUB Rj Rk Ri`

Dans `Ri`, on calcule `Rj - Rk`

---

#### ADI

- Permet d'ajouter une valeur à un registre du `Reg File`
- Syntaxe : ADI Ri A

- `Ri` : registre écrit  
- `A` : nombre en décimal

---

#### INC

- Permet de retrancher 1 à un registre
- Syntaxe : INC Ri

---

#### DEC

- Permet d'ajouter 1 à un registre
- Syntaxe : DEC Ri

---

#### RSH

- fait un decalage à gauche bit à bit de la valeur du registre
- Syntaxe : RSH Ri

**Exemple**

`RSH R1`

Si R1 = 00100100, au coup de clock suivant, R1 = 01001000

---

### Opérations CODE

#### LDI

- Permet de mettre une valeur dans un registre du `Reg File`
- Syntaxe : LDI Ri A

- `Ri` : registre écrit  
- `A` : nombre en décimal (<256)

---

#### JMP 

- Permet de mettre une valeur dans le program counter pour pouvoir faire des boucles
- Syntaxe : JMP A

- `A` : nombre en décimal (<1024)

---

#### BRH

- permet de jump si une condition est vrai
- les conditions sont:
  - zero `(=)` : si le derniere resultat de l'ALU est zero `(A=B)`
  - notzero `(!=)` : si le dernier resultat de l'ALU n'est pas zero `(A!=B)`
  - carry `(>=)` : si le derniere resultat de l'ALU est un overflow `(A>=B)`
  - notcarry `(<)` : si le derniere resultat de l'ALU n'est un overflow `(A<B)`

- Syntaxe : BRH setting A

- `A` : nombre en décimal (<1024)

---

#### CMP

- permet de comparer deux registres
- Syntaxe : CMP Rj Rk
- C'est equivalent a `SUB Rj Rk Ri` avec Ri egale a R0

**Exemple : Branch to 7 si R1 < R2**

`CMP R1 R2`
`BRH < 7`

Met le program counter a 7 si R1 < R2

---

#### HLT

- Stop la clock

