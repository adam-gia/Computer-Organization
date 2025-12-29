----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:36:10 04/14/2024 
-- Design Name: 
-- Module Name:    MEM_MUX - Behavioral 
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

entity MEM_MUX is
    Port ( byteOP : in  STD_LOGIC;
           dataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           dataOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0));
end MEM_MUX;

architecture Behavioral of MEM_MUX is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);
begin

	with byteOP select temp<=
		dataIN when '0',
		"000000000000000000000000"&dataIN(7 DOWNTO 0) when '1',
		dataIN when others;

	dataOUT<=temp;

end Behavioral;

