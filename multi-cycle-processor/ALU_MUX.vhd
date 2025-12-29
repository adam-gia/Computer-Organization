----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:04:49 04/12/2024 
-- Design Name: 
-- Module Name:    ALU_MUX - Behavioral 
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

entity ALU_MUX is
    Port ( RF : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PC : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Sel : in  STD_LOGIC;
           MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end ALU_MUX;

architecture Behavioral of ALU_MUX is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	
	with Sel select temp<=
		RF when '0',
		PC when '1',
		"00000000000000000000000000000000" when others;
	
	MUXOUT<=temp;
 
end Behavioral;

