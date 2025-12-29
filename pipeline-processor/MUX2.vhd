----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:30:52 04/06/2024 
-- Design Name: 
-- Module Name:    MUX2 - Behavioral 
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

entity MUX2 is
    Port ( RegData : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Compare : in  STD_LOGIC;
           DataOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end MUX2;

architecture Behavioral of MUX2 is

begin
	DataOUT<= DataIN when Compare = '1' else
				 RegData;

end Behavioral;

