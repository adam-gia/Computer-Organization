----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:32:22 04/12/2024 
-- Design Name: 
-- Module Name:    MEMSTAGE - Behavioral 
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

entity MEMSTAGE is
    Port ( MEM_byteOP : in STD_LOGIC;
			  CLK : in  STD_LOGIC;
           RST : in STD_LOGIC;
			  Mem_WrEn : in  STD_LOGIC;
           ALU_MEM_Addr : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_DataIn : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEM_DataOut : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end MEMSTAGE;

architecture Behavioral of MEMSTAGE is

component RAM
	PORT ( a : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
			 d : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
			 clk : IN STD_LOGIC;
			 we : IN STD_LOGIC;
			 spo : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
   );
end component;

--component BRAM
--	PORT (
--    clka : IN STD_LOGIC;
--    wea : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
--    addra : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
--    dina : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
--    douta : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
--  );
--end component;

component MEM_MUX
	Port ( byteOP : in  STD_LOGIC;
          dataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
          dataOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
end component;

signal muxIN_output : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal RAM_output : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal muxOUT_output : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	muxIN : MEM_MUX
		port map(
			byteOP=>MEM_byteOP,
			dataIN=>MEM_DataIn,
			dataOUT=>muxIN_output
		);
		
	muxOUT : MEM_MUX
		port map(
			byteOP=>MEM_byteOP,
			dataIN=>RAM_output,
			dataOUT=>muxOUT_output
		);

	MEM : RAM
		port map(
			a=>ALU_MEM_Addr(11 DOWNTO 2),
			d=>muxIN_output,
			clk=>CLK,
			we=>Mem_WrEn,
			spo=>RAM_output
		);
		
--	MEM : BRAM
--		port map(
--			addra=>ALU_MEM_Addr(11 DOWNTO 2),
--			dina=>muxIN_output,
--			clka=>CLK,
--			wea(0)=>Mem_WrEn,
--			douta=>RAM_output
--		);
		
	MEM_DataOut<=muxOUT_output;
		
end Behavioral;

