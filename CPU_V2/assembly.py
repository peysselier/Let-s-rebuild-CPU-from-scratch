OPCODE = {
    'NOP':'0000', 'HLT':'0001', 'ADD':'0010', 'SUB':'0011','CMP':'0011',
    'NOR':'0100', 'AND':'0101', 'XOR':'0110', 'RSH':'0111',
    'LDI':'1000', 'ADI':'1001', 'INC':'1001','DEC':'1001','JMP':'1010','BRH':'1011',
    'CAL':'1100', 'RET':'1101'
    }

WRITE = {
    'R1':'0001', 'R2':'0010', 'R3':'0011', 'R4':'0100', 'R5':'0101', 'R6':'0110', 'R7':'0111', 'R8':'1000',
    'R9':'1001', 'R10':'1010', 'R11':'1011', 'R12':'1100', 'R13':'1101', 'R14':'1110', 'R15':'1111',
    }

FLAGS = {
    'zero':'00', 'notzero':'01', 'carry':'10', 'notcarry':'11', '=':'00', '!=':'01', '>=':'10', '<':'11'
    } 

CALL = {}   

tokens = []

# eciture de CALL
with open('fichier.txt', 'r') as f:

    cpt_ligne = 0
    for ligne in f:
        tokens = ligne.strip().split()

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
        tokens = ligne.strip().split()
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
                value = bin(int(args[1]))[2:].zfill(8)

                code_machine = opcode + '_' + write  + '_' + value[0:4] + '_' + value[4:8] 

            elif instr == 'NOP':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            elif instr == 'HLT':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            elif instr == 'RSH':
                read = WRITE[args[0]]

                code_machine = opcode + '_' + read + '_' + '0000' + '_' + read

            elif instr == 'ADI':
                read = WRITE[args[0]]
                value = bin(int(args[1]))[2:].zfill(8)

                code_machine = opcode + '_' + read + '_' + value[0:4] + '_' + value[4:8] 

            elif instr == 'INC':
                read = WRITE[args[0]]

                code_machine = opcode + '_' + read + '_' + '0000' + '_' + '0001'

            elif instr == 'DEC':
                read = WRITE[args[0]]

                code_machine = opcode + '_' + read + '_' + '1111' + '_' + '1111'

            elif instr == 'JMP':
                value = bin(int(args[0]))[2:].zfill(10)

                code_machine = opcode + '_' + '00' + value[0:2] + '_' + value[2:6] + '_' + value[6:10] 

            elif instr == 'BRH':
                setting = FLAGS[args[0]]
                value = bin(int(args[1]))[2:].zfill(10)

                code_machine = opcode + '_' + setting + value[0:2] + '_' + value[2:6] + '_' + value[6:10]

            elif instr == 'CMP':
                read1 = WRITE[args[0]]
                read2 = WRITE[args[1]]

                code_machine = opcode + '_' + read1 + '_' + read2 + '_' + '0000'

            elif instr == 'CAL':
                value = bin(int(CALL[args[0]]))[2:].zfill(10)
                code_machine = opcode + '_' + '00' + value[0:2] + '_' + value[2:6] + '_' + value[6:10]

            elif instr == 'RET':
                code_machine = opcode + '_' + '0000' + '_' + '0000' + '_' + '0000'

            else:
                write = WRITE[args[2]]
                read1 = WRITE[args[0]]
                read2 = WRITE[args[1]]
            
                code_machine = opcode + '_' + read1 + '_' + read2 + '_' + write

            print(code_machine)

print(CALL)
