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
           Immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_Ain_sel : in STD_LOGIC;
           ALU_Bin_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC
			  );
end ALUSTAGE;

architecture Behavioral of ALUSTAGE is

component ALU
	Port ( A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Op : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           Res : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Zero : out  STD_LOGIC;
           Cout : out  STD_LOGIC;
           Ovf : out  STD_LOGIC
			  );
end component;

component ALU_MUX
	Port ( RF : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PC : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC;
           MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;
component ALU_MUX_3x1
	Port ( RF : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Imm : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

signal B_MUX_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal A_MUX_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	aluModule : ALU 
		port map(
			A=>A_MUX_OUT,
			B=>B_MUX_OUT,
			Op=>ALU_func,
			Res=>ALU_out,
			Zero=>ALU_zero,
			Cout=>ALU_carry_out,
			Ovf=>ALU_overflow 
			);
			
	select_A_mux : ALU_MUX
		port map(
			RF=>RF_A,
			PC=>PC,
			Sel=>ALU_Ain_sel,
			MUXOUT=>A_MUX_OUT
			);
	
	select_B_mux : ALU_MUX_3x1
		port map(
			RF=>RF_B,
			Imm=>Immed,
			Sel=>ALU_Bin_sel,
			MUXOUT=>B_MUX_OUT
			);

end Behavioral;

