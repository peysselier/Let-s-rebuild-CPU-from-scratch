OPCODE = {
    'NOP':'0000', 'BNK':'0000', 'HLT':'0001', 'ADD':'0010', 'MOV':'0010', 'LSH':'0010', 'SUB':'0011','CMP':'0011', 'NEG':'0011',
    'NOR':'0100', 'NOT':'0100', 'AND':'0101', 'XOR':'0110', 'RSH':'0111',
    'LDI':'1000', 'ADI':'1001', 'INC':'1001','DEC':'1001','JMP':'1010','BRH':'1011',
    'CAL':'1100', 'RET':'1101', 'LOD':'1110', 'STR':'1111'
    }

WRITE = {
    'R0':'0000', 'R1':'0001', 'R2' :'0010', 'R3' :'0011', 'R4' :'0100', 'R5' :'0101', 'R6' :'0110', 'R7' :'0111',
    'R8':'1000', 'R9':'1001', 'R10':'1010', 'R11':'1011', 'R12':'1100', 'R13':'1101', 'R14':'1110', 'R15':'1111'
    }

FLAGS = {
    'zero':'00', 'notzero':'01', 'carry':'10', 'notcarry':'11',
    'z':'00',    'nz':'01',      'c':'10',     'nc':'11',
    '=':'00',    '!=':'01',      '>=':'10',    '<':'11'
    }

CALL = {}

OFFSET_MIN = 0
OFFSET_MAX = 15

COMMENTAIRES = ('//', '#', ';')

tokens = []

programme = []

def champ(texte, nbits, mini, maxi):
    #Convertit un nombre en binaire sur nbits (complement a 2 si negatif)
    val = int(texte)
    if not mini <= val <= maxi:
        raise ValueError(f"Valeur hors limites : {val} (attendu entre {mini} et {maxi})")
    return format(val & ((1 << nbits) - 1), f'0{nbits}b')


def adresse(arg):
    #Renvoie l'adresse sur 10 bits d'un label (.xxx) ou d'un nombre
    if arg[0] == '.':
        if arg not in CALL:
            raise ValueError(f"Label inconnu : '{arg}'")
        val = CALL[arg]
    else:
        val = arg
    return champ(val, 10, 0, 1023)


def sans_commentaire(ligne):
    #Renvoie la ligne sans son commentaire
    for debut in COMMENTAIRES:
        ligne = ligne.split(debut)[0]
    return ligne


# eciture de CALL
with open('fichier.txt', 'r') as f:

    cpt_ligne = 0
    for ligne in f:
        tokens = sans_commentaire(ligne).split()

        if not tokens:
            continue

        if tokens[0][0] == '.':
            CALL[tokens[0]] = cpt_ligne

            if len(tokens) == 1:
                continue

        cpt_ligne += 1

# ecriture assembleur
with open('fichier.txt', 'r') as f:

    for ligne in f:
        tokens = sans_commentaire(ligne).split()
        i = 0

        if not tokens:
            continue

        if tokens[i][0] == '.':
            i += 1

            if len(tokens) == 1:
                continue

        instr = tokens[i]
        args = tokens[i + 1:]

        if instr in OPCODE:
            opcode = OPCODE[instr]

            if instr == 'LDI':
                write = WRITE[args[0]]
                value = champ(args[1], 8, -128, 255)

                code_machine = opcode + '_' + write  + '_' + value[0:4] + '_' + value[4:8]

            elif instr == 'NOP':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            elif instr == 'BNK':
                value = champ(args[0], 8, 0, 255)

                code_machine = opcode + '_' + value[0:4] + '_' + value[4:8] + '_' + '0001'

            elif instr == 'HLT':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            elif instr == 'RSH':
                read = WRITE[args[0]]
                write = WRITE[args[1]] if len(args) > 1 else read

                code_machine = opcode + '_' + read + '_' + '0000' + '_' + write

            elif instr == 'ADI':
                read = WRITE[args[0]]
                value = champ(args[1], 8, -128, 255)

                code_machine = opcode + '_' + read + '_' + value[0:4] + '_' + value[4:8]

            elif instr == 'INC':
                read = WRITE[args[0]]

                code_machine = opcode + '_' + read + '_' + '0000' + '_' + '0001'

            elif instr == 'DEC':
                read = WRITE[args[0]]

                code_machine = opcode + '_' + read + '_' + '1111' + '_' + '1111'

            elif instr == 'JMP':
                value = adresse(args[0])

                code_machine = opcode + '_' + '00' + value[0:2] + '_' + value[2:6] + '_' + value[6:10]

            elif instr == 'BRH':
                setting = FLAGS[args[0]]
                value = adresse(args[1])

                code_machine = opcode + '_' + setting + value[0:2] + '_' + value[2:6] + '_' + value[6:10]

            elif instr == 'CMP':
                read1 = WRITE[args[0]]
                read2 = WRITE[args[1]]

                code_machine = opcode + '_' + read1 + '_' + read2 + '_' + '0000'

            elif instr == 'CAL':
                value = adresse(args[0])

                code_machine = opcode + '_' + '00' + value[0:2] + '_' + value[2:6] + '_' + value[6:10]

            elif instr == 'RET':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            elif instr == 'MOV':
                read = WRITE[args[0]]
                write = WRITE[args[1]]
                
                code_machine = opcode + '_' + read + '_' + WRITE['R0'] + '_' + write

            elif instr == 'LSH':
                read = WRITE[args[0]]
                write = WRITE[args[1]] if len(args) > 1 else read
                
                code_machine = opcode + '_' + read + '_' + read + '_' + write

            elif instr == 'NEG':
                read = WRITE[args[0]]
                write = WRITE[args[1]]
                
                code_machine = opcode + '_' + WRITE['R0'] + '_' + read + '_' + write

            elif instr == 'NOT':
                read = WRITE[args[0]]
                write = WRITE[args[1]]
                
                code_machine = opcode + '_' + read + '_' + WRITE['R0'] + '_' + write

            elif instr == 'LOD':
                read = WRITE[args[0]]
                write = WRITE[args[1]]
                if len(args) > 2:
                    value = champ(args[2], 4, OFFSET_MIN, OFFSET_MAX)
                else:
                    value = '0000'

                code_machine = opcode + '_' + read + '_' + write + '_' + value
            
            elif instr == 'STR':
                read = WRITE[args[0]]
                write = WRITE[args[1]]
                if len(args) > 2:
                    value = champ(args[2], 4, OFFSET_MIN, OFFSET_MAX)
                else:
                    value = '0000'

                code_machine = opcode + '_' + read + '_' + write + '_' + value

            else:
                write = WRITE[args[2]]
                read1 = WRITE[args[0]]
                read2 = WRITE[args[1]]

                code_machine = opcode + '_' + read1 + '_' + read2 + '_' + write

            print(code_machine)
            programme.append(code_machine)

        else:
            raise ValueError(f"Instruction inconnue : '{instr}' dans : {ligne.strip()}")

# ecriture du fichier programme_bin.txt
with open('programme_bin.txt', 'w') as f:
    for ligne in programme:
        f.write(ligne + '\n')

# ecriture du fichier programme_hex.txt
with open('programme_hex.txt', 'w') as f:
    f.write('v2.0 raw\n')
    for ligne in programme:
        valeur = int(ligne.replace('_', ''), 2)
        f.write(format(valeur, '04x') + '\n')

print(CALL)