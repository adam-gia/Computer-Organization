----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:49:47 04/06/2024 
-- Design Name: 
-- Module Name:    MUX32 - Behavioral 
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

library work;
use work.reg_array_pkg.all; 

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MUX32 is
    Port ( registers : in reg_array;
           addr : in STD_LOGIC_VECTOR(4 DOWNTO 0);
           MUXOUT : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end MUX32;

architecture Behavioral of MUX32 is

begin
	
	with addr select MUXOUT<=
		registers(0)  when "00000",
		registers(1)  when "00001",
		registers(2)  when "00010",
		registers(3)  when "00011",
		registers(4)  when "00100",
		registers(5)  when "00101",
		registers(6)  when "00110",
		registers(7)  when "00111",
		registers(8)  when "01000",
		registers(9)  when "01001",
		registers(10) when "01010",
		registers(11) when "01011",
		registers(12) when "01100",
		registers(13) when "01101",
		registers(14) when "01110",
		registers(15) when "01111",
		registers(16) when "10000",
		registers(17) when "10001",
		registers(18) when "10010",
		registers(19) when "10011",
		registers(20) when "10100",
		registers(21) when "10101",
		registers(22) when "10110",
		registers(23) when "10111",
		registers(24) when "11000",
		registers(25) when "11001",
		registers(26) when "11010",
		registers(27) when "11011",
		registers(28) when "11100",
		registers(29) when "11101",
		registers(30) when "11110",
		registers(31) when others;

end Behavioral;

