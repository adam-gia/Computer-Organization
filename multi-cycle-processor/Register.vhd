----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    14:27:50 04/05/2024 
-- Design Name: 
-- Module Name:    Register - Behavioral 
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

entity Reg is
    Port ( CLK : in  STD_LOGIC;
			  RST : in STD_LOGIC;
           WE : in  STD_LOGIC;
           Data : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Dout : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end Reg;

architecture Behavioral of Reg is

begin
	process
		begin
			Wait until CLK'Event and CLK='1';
			if(RST = '1') then
				Dout<="00000000000000000000000000000000";
			elsif(WE = '1') then
				Dout<=Data;
			end if;
	end process;
end Behavioral;

