----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:09:04 06/13/2024 
-- Design Name: 
-- Module Name:    ForwardMUX - Behavioral 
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

entity ForwardMUX is
    Port ( DataIn1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIn2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIn3 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           DataOut : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end ForwardMUX;

architecture Behavioral of ForwardMUX is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	with Sel select temp<=
		DataIn1 when "00",
		DataIn2 when "01",
		DataIn3 when "10",
		"00000000000000000000000000000000" when others;

	DataOut<=temp;

end Behavioral;

