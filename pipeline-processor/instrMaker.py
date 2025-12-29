def decimal_to_binary(decimal_num, num_bits):
    # Convert decimal number to binary string with specified number of bits
    binary_str = bin(decimal_num & (2**num_bits-1))[2:].zfill(num_bits)
    return binary_str

def assembleRtype(assemplyInstruction):

    Opcode = '100000'

    instruction = assemplyInstruction.split(' ', 1)[0]

    if(instruction == 'add' or instruction == 'sub' or instruction == 'and' or instruction == 'or'):
        instruction, Rd_str, Rs_str, rt_str = assemplyInstruction.split()

        Rs = int(Rs_str)
        Rd = int(Rd_str)
        rt = int(rt_str)
        
        # Convert Rs and Rd to 5-bit binary
        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        rt_binary = decimal_to_binary(rt, 5)

    else:
        instruction, Rd_str, Rs_str = assemplyInstruction.split()
        Rs = int(Rs_str)
        Rd = int(Rd_str)
        rt = 0

        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        rt_binary = decimal_to_binary(rt, 5)

    if instruction == 'add':
        func = '110000'
    elif instruction == 'sub':
        func = '110001'
    elif instruction == 'and':
        func = '110010'
    elif instruction == 'not':
        func = '110100'
    elif instruction == 'or':
        func = '110011'
    elif instruction == 'sra':
        func = '111000'
    elif instruction == 'srl':
        func = '111001'
    elif instruction == 'sll':
        func = '111010'
    elif instruction == 'rol':
        func = '111100'
    elif instruction == 'ror':
        func = '111101'
    else:
        print("Invalid instruction. Please enter one of the provided instructions.")
        return -1

    binaryInstr = Opcode+Rs_binary+Rd_binary+rt_binary+'00000'+func
    print(binaryInstr)

    print(Opcode+" "+Rs_binary+" "+Rd_binary+" "+rt_binary+" "+'00000'+" "+func)

    print("Opcode| Rs  | Rd  | rt  |  -  | func")

    return binaryInstr

def assembleItype(assemplyInstruction):
    
    instruction = assemplyInstruction.split(' ', 1)[0]

    if(instruction == 'li' or instruction == 'lui') :
        instruction, Rd_str, immed_str = assemplyInstruction.split()

        Rs = 0
        Rd = int(Rd_str)
        immed = int(immed_str)
        
        # Convert Rs and Rd to 5-bit binary
        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        immed_binary = decimal_to_binary(immed, 16)

    elif(instruction == 'addi' or instruction == 'andi' or instruction == 'ori' or instruction == 'beq' or instruction == 'bne') :
        instruction, Rd_str, Rs_str, immed_str = assemplyInstruction.split()

        Rs = int(Rs_str)
        Rd = int(Rd_str)
        immed = int(immed_str)
        
        # Convert Rs and Rd to 5-bit binary
        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        immed_binary = decimal_to_binary(immed, 16)

    elif(instruction == 'lb' or instruction == 'sb' or instruction == 'lw' or instruction == 'sw') :
        instruction, Rd_str, Rs_str, immed_str = assemplyInstruction.split()

        Rs = int(Rs_str)
        Rd = int(Rd_str)
        immed = int(immed_str)
        
        # Convert Rs and Rd to 5-bit binary
        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        immed_binary = decimal_to_binary(immed, 16)
    else:
        instruction, immed_str = assemplyInstruction.split()

        Rs = 0
        Rd = 0
        immed = int(immed_str)
        
        # Convert Rs and Rd to 5-bit binary
        Rs_binary = decimal_to_binary(Rs, 5)
        Rd_binary = decimal_to_binary(Rd, 5)
        immed_binary = decimal_to_binary(immed, 16)

    if instruction == 'li':
        Opcode = '111000'
    elif instruction == 'lui':
        Opcode = '111001'
    elif instruction == 'addi':
        Opcode = '110000'
        
    elif instruction == 'andi':
        Opcode = '110010'
       
    elif instruction == 'ori':
        Opcode = '110011'
        
    elif instruction == 'b':
        Opcode = '111111'
    elif instruction == 'beq':
        Opcode = '010000'
       
    elif instruction == 'bne':
        Opcode = '010001'
       
    elif instruction == 'lb':
        Opcode = '000011'
       
    elif instruction == 'sb':
        Opcode = '000111'
        
    elif instruction == 'lw':
        Opcode = '001111'
       
    elif instruction == 'sw':
        Opcode = '011111'
       
    else:
        print("Invalid instruction.")
        return

    binaryInstr = Opcode+Rs_binary+Rd_binary+immed_binary
    print("\n"+binaryInstr)


    print(Opcode+" "+Rs_binary+" "+Rd_binary+" "+immed_binary)

    print("Opcode| Rs  | Rd  |   Immediate  ")

    return binaryInstr

def main():
    print("Choose between R type and I type:")
    print("R type")
    print("I type")

    choice = input("Enter your choice (R or I): ")

    if choice == 'R' or choice == 'r':
        print("You chose R type.")
        instruction = input("Enter the instruction (add, sub, and, not, or, sra, srl, sll, rol, ror): ")

        binaryInstr = assembleRtype(instruction)


    elif choice == 'I' or choice == 'i':
        print("You chose I type.")
        instruction = input("Enter the instruction (li, lui, addi, andi, ori, b, beq, bne, lb, sb, lw, sw): ")

        binaryInstr = assembleItype(instruction)

    else:
        print("Invalid choice. Please enter R or I.")

if __name__ == "__main__":
    main()
