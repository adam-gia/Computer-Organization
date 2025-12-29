----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:29:35 04/10/2024 
-- Design Name: 
-- Module Name:    DECSTAGE - Behavioral 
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

entity DECSTAGE is
    Port ( Instr : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_WrEn : in  STD_LOGIC;
           --ALU_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           --MEM_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  DataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           --RF_WrData_sel : in  STD_LOGIC;
           RegDst : in STD_LOGIC;
			  Clk : in  STD_LOGIC;
           Rst : in  STD_LOGIC;
           Immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           RF_A : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  WrDst : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  WriteReg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  RsRegister : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  RtRegister : out STD_LOGIC_VECTOR(4 DOWNTO 0)
			  );
end DECSTAGE;

architecture Behavioral of DECSTAGE is

component Register_file
	Port (  Ard1 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Ard2 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Awr : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Dout1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Dout2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Din : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           WrEn : in  STD_LOGIC;
           Clk : in  STD_LOGIC;
			  Rst : in STD_LOGIC
			 );
end component;
	
--component DEC_MUX32
--	Port (  ALU_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
--           MEM_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
--           SEL : in  STD_LOGIC;
--           DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
--			  );
--end component;
	
component DEC_MUX5
	 Port ( INSTR15_11 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           INSTR20_16 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           SEL : in  STD_LOGIC;
           DOUT : out  STD_LOGIC_VECTOR(4 DOWNTO 0)
			  );
end component;

component DEC_16to32_Converter
	Port (  DIN : in  STD_LOGIC_VECTOR(15 DOWNTO 0);
           Immed_sel : in STD_LOGIC_VECTOR(1 DOWNTO 0);
			  DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end component;
			 
signal MUX_READ : STD_LOGIC_VECTOR(4 DOWNTO 0);
--signal MUX_WRITE : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	RF : Register_file
		port map(
			  Ard1=>Instr(25 DOWNTO 21),
           Ard2=>MUX_READ,
           Awr=>WrDst,
           Dout1=>RF_A,
           Dout2=>RF_B,
           Din=>DataIN,
           WrEn=>RF_WrEn,
           Clk=>Clk,
			  Rst=>Rst
		);
	
	MUXRD : DEC_MUX5
		port map(
			  INSTR15_11=>Instr(15 DOWNTO 11), 
           INSTR20_16=>Instr(20 DOWNTO 16),
           SEL=>RegDst,
           DOUT=>MUX_READ
		);
		
--	MUXWR : DEC_MUX32
--		port map(
--			  ALU_OUT=>ALU_out,
--           MEM_OUT=>MEM_out,
--           SEL=>RF_WrData_sel,
--           DOUT=>MUX_WRITE
--		);
		
	CONV : DEC_16to32_Converter
		port map(
			  DIN=>Instr(15 DOWNTO 0),
           Immed_sel=>Immed_sel,
			  DOUT=>Immed
		);
		
	WriteReg<=Instr(20 DOWNTO 16);
	RtRegister<=Instr(15 DOWNTO 11);
	RsRegister<=Instr(25 DOWNTO 21);
end Behavioral;

