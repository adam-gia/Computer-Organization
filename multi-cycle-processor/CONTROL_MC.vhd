----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:18:34 05/27/2024 
-- Design Name: 
-- Module Name:    CONTROL_MC - Behavioral 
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

entity CONTROL_MC is
		port(	  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           Opcode : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  func : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  ALU_zero : in STD_LOGIC;
			  
			  byteOP : out STD_LOGIC;
			  --branchEQ : out STD_LOGIC;
			  --branchNE : out STD_LOGIC;
			  --branchImmed : out  STD_LOGIC;
           PC_LdEn : out  STD_LOGIC;
           PCSource : out STD_LOGIC;
			  IM_sel : out STD_LOGIC;
			  RF_WrEn : out  STD_LOGIC;
           RF_WrData_sel : out  STD_LOGIC;
           RF_B_sel : out  STD_LOGIC;
           Immed_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Ain_sel : out  STD_LOGIC;
			  ALU_Bin_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_func : out STD_LOGIC_VECTOR(3 DOWNTO 0);
			  Mem_WrEn : out  STD_LOGIC;
			  
			  WE_instr : out STD_LOGIC;
			  WE_A : out STD_LOGIC;
			  WE_B : out STD_LOGIC;
			  WE_ALU : out STD_LOGIC;
			  WE_MEM : out STD_LOGIC
			  
			 );
		  
end CONTROL_MC;

architecture Behavioral of CONTROL_MC is
	type states is (instrFetch, decode, rtypeExec, itypeExec, memAddr, branchCompl, memLoad, memStore, ritypeCompl, memReadCompl);
	signal currState, nextState : states;

begin
	
	fsm : process(Opcode, ALU_zero, currState)
	begin

	case currState is
		when instrFetch =>
			--IF
			PCSource <= '1';
			IM_sel <= '0';
			PC_LdEn <='1';
			--DEC
			RF_WrEn<='0';
			RF_WrData_sel<='0';
			RF_B_sel<='0';
			Immed_sel<="00";
			--ALU
			ALU_Ain_sel<='1';
			ALU_Bin_sel<="10";-- +4
			ALU_func<="0000";--add
			--MEM
			Mem_WrEn<='0';
			byteOP<='0';
			--Registers
			WE_instr<='1';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='0';
		
		nextState<=decode;
			
		when decode =>
			--Registers
			WE_instr<='0';
			WE_A<='1';
			WE_B<='1';
			WE_ALU<='1';
			WE_MEM<='0';
			PC_LdEn <='0';
			
			if (Opcode="100000") then --R type
				RF_B_sel<='0';
				Immed_sel<="00";
				nextState<=rtypeExec;
			elsif (Opcode="111000" or Opcode = "111001" or Opcode = "110000" or Opcode="110010" or Opcode="110011") then --I type
				RF_B_sel<='1';
				if(Opcode="110010" or Opcode="110011") then --andi, ori
					Immed_sel<="00";
				elsif(Opcode="111001") then --lui
					Immed_sel<="10";
				else --li, addi
					Immed_sel<="01";
				end if;
				nextState<=itypeExec;
			elsif (Opcode = "000011" or Opcode="001111" or Opcode="000111" or Opcode="011111") then --Load/Store
				Immed_sel<="01";
				RF_B_sel<='1';
				nextState<=memAddr;
			elsif (Opcode="111111" or Opcode="010000" or Opcode="010001") then --Branch
				ALU_Ain_sel<='1';
				ALU_Bin_sel<="01";
				Immed_sel<="11";
				RF_B_sel<='1';
				nextState<=branchCompl;
			else
				nextState<=instrFetch;
			end if;
			
		when rtypeExec =>
			ALU_Ain_sel<='0';
			ALU_Bin_sel<="00";
			ALU_func<=func(3 DOWNTO 0);
			
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='1';
			WE_MEM<='0';
			
			nextState<=ritypeCompl;
			
		when itypeExec =>
			ALU_Ain_sel<='0';
			ALU_Bin_sel<="01";
			
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='1';
			WE_MEM<='0';
			
			if(Opcode="110010") then
				ALU_func<="0010";
			elsif(Opcode="110011") then
				ALU_func<="0011";
			else
				ALU_func<="0000";
			end if;
			
			nextState<=ritypeCompl;
			
		when memAddr =>
			ALU_Ain_sel<='0';
			ALU_Bin_sel<="01";
			ALU_func<="0000";
			
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='1';
			WE_MEM<='0';
			
			if(Opcode="000011" or Opcode="001111") then --Lb/Lw
				if(Opcode="000011") then
					byteOP<='1';
				else
					byteOP<='0';
				end if;
				nextState<=memLoad;
			elsif(Opcode="000111" or Opcode="011111") then --Sb/Sw
				if(Opcode="000111") then
					byteOP<='1';
				else
					byteOP<='0';
				end if;
				nextState<=memStore;
			end if;
			
		when branchCompl =>
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='0';
			
			ALU_func<="0001";
			ALU_Ain_sel<='0';
			ALU_Bin_sel<="00";
			
			if(Opcode="111111" or Opcode="010000") then --B, Beq
				if(ALU_zero='1') then
					IM_sel<='1';
					PC_LdEn<='1';
					PCSource<='0';
				else
					IM_sel<='0';
					PC_LdEn<='0';
					PCSource<='0';
				end if;
			else		--Bne
				if(ALU_zero='0') then
					IM_sel<='1';
					PC_LdEn<='1';
					PCSource<='0';
				else
					IM_sel<='0';
					PC_LdEn<='0';
					PCSource<='0';
				end if;
			end if;
			
			nextState<=instrFetch;
		when memLoad =>
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='1';
			
			nextState<=memReadCompl;
		when memStore =>
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='0';
			
			Mem_WrEn<='1';
			
			nextState<=instrFetch;
		when ritypeCompl =>
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='0';
			
			RF_WrEn<='1';
			nextState<=instrFetch;
		when memReadCompl =>
			--Registers
			WE_instr<='0';
			WE_A<='0';
			WE_B<='0';
			WE_ALU<='0';
			WE_MEM<='0';
						
			RF_WrData_sel<='1';
			RF_WrEn<='1';

			nextState<=instrFetch;
		when others =>
			nextState <= instrFetch;
			
		end case;
		
		end process fsm;
		
		sync : process
		begin
			wait until CLK'Event and CLK='1';
		
			if RST='1' then
				currState<=instrFetch;
			else
				currState<=nextState;
			end if;
		end process sync;
		
end Behavioral;

