# CPU_V1

64 registres de code

15 registres CPU

## Liste des opérations

- **[ALU](#opérations-dalu)** : ADD, OR, XNOR, NAND, NOR, XOR, AND, SUB  
- **[CODE](#opérations-code)** : LOAD, HALT, JUMP, JUMPIF  

---

## Syntaxes

### Opérations d'ALU

- `Rd` : registre de destination (écrit)
- `Rs1` et `Rs2` : registres opérés (lus)

**Exemple avec SUB :**

`SUB Rd Rs1 Rs2`  

Dans `Rd`, on calcule `Rs1 - Rs2`

---

### Opérations CODE

#### HALT

- Permet de couper la clock  
- S'écrit seul : HALT

---

#### LOAD

- Permet de mettre une valeur dans un registre  
- Syntaxe : LOAD Rd A

- `Rd` : registre écrit  
- `A` : nombre décimal  

---

#### JUMP

- Permet de changer la valeur de la clock  
- Syntaxe : JUMP B

- `B` : nouvelle valeur de la clock  

---

#### JUMPIF

- Permet de changer la valeur de la clock si le dernier résultat de l'ALU vaut 0  
- Syntaxe : JUMPIF B

- `B` : nouvelle valeur de la clock  
