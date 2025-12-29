----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    11:33:05 04/12/2024 
-- Design Name: 
-- Module Name:    CONTROL - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity CONTROL is
    Port (           
			  Opcode : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  func : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  stall : in STD_LOGIC;
			  
           PC_LdEn : out  STD_LOGIC;
           RF_WrEn : out  STD_LOGIC;
           RF_WrData_sel : out  STD_LOGIC;
           RegDst : out  STD_LOGIC;
           Immed_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Bin_sel : out  STD_LOGIC;
           ALU_func : out STD_LOGIC_VECTOR(3 DOWNTO 0);
			  Mem_WrEn : out  STD_LOGIC;
			  byteOP : out STD_LOGIC;
			  branchEQ : out STD_LOGIC;
			  branchNE : out STD_LOGIC;
			  branchImmed : out  STD_LOGIC;
			  MEM_Read : out STD_LOGIC;
			  IFID_we : out STD_LOGIC
         );
end CONTROL;

architecture Behavioral of CONTROL is

begin
	process(Opcode, func)
		begin 
--			if(stall = '1') then
--				PC_LdEn<='0';
--				RegDst<='0';
--				RF_WrEn<='0';
--				RF_WrData_sel<='0';
--				ALU_Bin_sel<='0';
--				branchEQ<='0';
--				branchNE<='0';
--				branchImmed<='0';
--				byteOP<='0';
--				Mem_WrEn<='0';
--				MEM_Read<='0';
--				IFID_we<='0';
			
			if (Opcode="000000") then
				PC_LdEn<='1';
				RegDst<='0';
				RF_WrEn<='0';
				RF_WrData_sel<='0';
				ALU_Bin_sel<='0';
				branchEQ<='0';
				branchNE<='0';
				branchImmed<='0';
				byteOP<='0';
				Mem_WrEn<='0';
				MEM_Read<='0';
				IFID_we<='1';
				
			elsif (Opcode="100000") then --ARITHM AND LOGICAL
				byteOP<='0';
				
				PC_LdEn<='1';
				branchImmed<='0';
				branchEQ<='0';
				branchNE<='0';
				
				RF_WrEn<='1';
				RF_WrData_sel<='0';
				RegDst<='0';
				
				ALU_Bin_sel<='0';
				ALU_func<=func(3 DOWNTO 0); 
				
				Mem_WrEn<='0';
				MEM_Read<='0';
				IFID_we<='1';
			
			else --IMMEDIATE
				--Defaults
				PC_LdEn<='1';--Panta 1
				RegDst<='1';--Panta 1 stis immediate
				
				RF_WrEn<='1';--Panta 1 ektos branch kai store
				RF_WrData_sel<='0';--Panta 0 ektos load/store
				
				ALU_Bin_sel<='1';--Ektos branch
				
				branchEQ<='0';--Beq
				branchNE<='0';--Bne
				branchImmed<='0';--B
				
				byteOP<='0';--Lb/Sb
				
				Mem_WrEn<='0';--Ektos store
				MEM_Read<='0';
				
				IFID_we<='1';
				
				if Opcode = "111000" or Opcode = "110000" then --addi/li(rs=0)		
					Immed_sel<="01";
					ALU_func<="0000";--add
				
				elsif Opcode ="111001" then--lui		
					Immed_sel<="10";				
					ALU_func<="0000";--add
					
				elsif Opcode = "110010" then--andi				
					Immed_sel<="00";				
					ALU_func<="0010";--and
					
				elsif Opcode = "110011" then --ori
					Immed_sel<="00";					
					ALU_func<="0011";--or
				
				elsif Opcode = "111111" then --B
					branchImmed<='1';
					RF_WrEn<='0';
					Immed_sel<="11";
				
				elsif Opcode = "010000" then --Beq
					branchEQ<='1';										
					RF_WrEn<='0';					
					Immed_sel<="11";					
					ALU_Bin_sel<='0';
					ALU_func<="0001";
				
				elsif Opcode = "010001" then --Bne
					branchNE<='1';					
					RF_WrEn<='0';					
					Immed_sel<="11";					
					ALU_Bin_sel<='0';
					ALU_func<="0001";					
				
				elsif Opcode = "000011" then --Lb	
					byteOP<='1';
					RF_WrData_sel<='1';
					Immed_sel<="01";				
					ALU_func<="0000";
					MEM_Read<='1';
					
				elsif Opcode = "000111" then --Sb
					byteOP<='1';					
					RF_WrEn<='0';
					RF_WrData_sel<='1';
					Immed_sel<="01";
					ALU_func<="0000";					
					Mem_WrEn<='1';	
					
				elsif Opcode = "001111" then --Lw	
					RF_WrData_sel<='1';
					Immed_sel<="01";					
					ALU_func<="0000";
					MEM_Read<='1';							
				
				elsif Opcode = "011111" then --Sw	
					RF_WrEn<='0';
					RF_WrData_sel<='1';
					Immed_sel<="01";					
					ALU_func<="0000";
					Mem_WrEn<='1';
				else
					PC_LdEn<='1';
					RegDst<='0';
					RF_WrEn<='0';
					RF_WrData_sel<='0';
					ALU_Bin_sel<='0';
					branchEQ<='0';
					branchNE<='0';
					branchImmed<='0';
					byteOP<='0';
					Mem_WrEn<='0';
					MEM_Read<='0';
				
				end if;
				
			end if;
	end process;
end Behavioral;

