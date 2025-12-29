----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:44:58 04/08/2024 
-- Design Name: 
-- Module Name:    IF_MUX - Behavioral 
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

entity IF_MUX is
    Port ( PC_plus4 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PC_immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PC_sel : in STD_LOGIC;
			  MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end IF_MUX;

architecture Behavioral of IF_MUX is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	with PC_sel select temp <=
		PC_plus4 when '0',
		PC_immed when '1',
		"11111111111111111111111111111111" when others;
	
	MUXOUT<=temp;

end Behavioral;

