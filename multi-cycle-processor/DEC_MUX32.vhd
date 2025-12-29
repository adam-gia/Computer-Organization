----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:38:52 04/10/2024 
-- Design Name: 
-- Module Name:    DEC_MUX32 - Behavioral 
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

entity DEC_MUX32 is
    Port ( ALU_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           SEL : in  STD_LOGIC;
           DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end DEC_MUX32;

architecture Behavioral of DEC_MUX32 is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	
	with sel select temp<=
		ALU_OUT when '0',
		MEM_OUT when others;
		
	DOUT<=temp;
	
end Behavioral;

