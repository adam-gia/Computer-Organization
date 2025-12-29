----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:43:07 04/10/2024 
-- Design Name: 
-- Module Name:    DEC_MUX5 - Behavioral 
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

entity DEC_MUX5 is
    Port ( INSTR15_11 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           INSTR20_16 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           SEL : in  STD_LOGIC;
           DOUT : out  STD_LOGIC_VECTOR(4 DOWNTO 0));
end DEC_MUX5;

architecture Behavioral of DEC_MUX5 is

signal temp : STD_LOGIC_VECTOR(4 DOWNTO 0);

begin

	with SEL select temp<=
		INSTR15_11 when '0',
		INSTR20_16 when others;
	
	DOUT<=temp;

end Behavioral;

