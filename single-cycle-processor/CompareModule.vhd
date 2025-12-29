----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:13:57 04/05/2024 
-- Design Name: 
-- Module Name:    CompareModule - Behavioral 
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

entity CompareModule is
    Port ( Ard : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Awr : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           WrEn : in  STD_LOGIC;
           CompareOUT : out  STD_LOGIC);
end CompareModule;

architecture Behavioral of CompareModule is
	begin
		process(Ard, Awr, WrEn)	
			begin
			if(Ard = "00000") then
				CompareOUT<='0';
			elsif(WrEn='1' and (Ard = Awr)) then
				CompareOUT<='1';
			else
				CompareOUT<='0';
			end if;
		end process;

end Behavioral;

