----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:01:19 04/12/2024 
-- Design Name: 
-- Module Name:    ALUSTAGE - Behavioral 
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

entity ALUSTAGE is
    Port ( RF_A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  EXMEM : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_Bin_sel : in  STD_LOGIC;
           ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
			  ForwardA : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ForwardB : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  ALU_B : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end ALUSTAGE;

architecture Behavioral of ALUSTAGE is

component ALU
	Port (  A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Op : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           Res : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Zero : out  STD_LOGIC;
           Cout : out  STD_LOGIC;
           Ovf : out  STD_LOGIC
			  );
end component;

component ALU_MUX
	Port (  RF : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Imm : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC;
           MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component ForwardMUX
	Port (  DataIn1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIn2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIn3 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           DataOut : out  STD_LOGIC_VECTOR(31 DOWNTO 0));
end component;			 
			 
signal MUX_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal forwardA_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal forwardB_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	aluModule : ALU 
		port map(
			A=>forwardA_signal,
			B=>MUX_OUT,
			Op=>ALU_func,
			Res=>ALU_out,
			Zero=>ALU_zero,
			Cout=>ALU_carry_out,
			Ovf=>ALU_overflow 
			);
	
	forwardMUXA : ForwardMUX
		port map(
			DataIn1=>RF_A,
         DataIn2=>MEMWB,
         DataIn3=>EXMEM,
         Sel=>ForwardA,
         DataOut=>forwardA_signal
		);
	
	forwardMUXB : ForwardMUX
		port map(
			DataIn1=>RF_B,
         DataIn2=>MEMWB,
         DataIn3=>EXMEM,
         Sel=>ForwardB,
         DataOut=>forwardB_signal
		);
	
	mux : ALU_MUX
		port map(
			RF=>forwardB_signal,
			Imm=>Immed,
			Sel=>ALU_Bin_sel,
			MUXOUT=>MUX_OUT
			);
			
ALU_B<=forwardB_signal;

end Behavioral;

