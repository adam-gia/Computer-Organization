----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:39:10 04/08/2024 
-- Design Name: 
-- Module Name:    IFSTAGE - Behavioral 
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

entity IFSTAGE is
    Port ( Clk : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           PC_LdEn : in  STD_LOGIC;
			  PC_input : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_REG : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           IM_sel : in  STD_LOGIC;
           Instr : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_out : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end IFSTAGE;

architecture Behavioral of IFSTAGE is

component IF_MUX
	Port ( PC : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_REG : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           IM_sel : in STD_LOGIC;
			  MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

--component IF_Incrementor
--	Port ( pc : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
--          pc_plus_4 : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
--			);
--end component;
--
--component IF_Add_Immed
--	Port ( immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
--           pc : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
--           pc_plus_immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
--			 );
--	end component;
	
component PC
	Port ( PC_LdEn : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
			  RST : in STD_LOGIC;
           DIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
	end component;
	
component IMEM
	Port ( a : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
			 --clk : IN STD_LOGIC;
			 spo : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
	end component;
	
signal MUX_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal PC_OUT_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
--signal INCR_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
--signal IMMED_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);


begin

	progCounter : PC
		port map(
			PC_LdEn=>PC_LdEn,
			CLK=>Clk,
			RST=>Reset,
			DIN=>PC_input,
			DOUT=>PC_OUT_signal
		);
	
--	incrementor : IF_Incrementor
--		port map(
--			pc=>PC_OUT_signal,
--			pc_plus_4=>INCR_OUT
--		);
--		
--	immed_adder : IF_Add_Immed
--		port map(
--			immed=>PC_Immed,
--			pc=>INCR_OUT,
--			pc_plus_immed=>IMMED_OUT
--		);
--	
	mux : IF_MUX
		port map(
			PC=>PC_OUT_signal,
         ALU_REG=>ALU_REG,
         IM_sel=>IM_sel,
			MUXOUT=>MUX_OUT
		);
	
	instrMemory : IMEM
		port map(
			a=>MUX_OUT(11 DOWNTO 2),
			--clk=>Clk,
			spo=>Instr
		);
	PC_out<=PC_OUT_signal;
end Behavioral;

