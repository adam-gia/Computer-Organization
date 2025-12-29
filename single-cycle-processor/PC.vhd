----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:09:31 04/08/2024 
-- Design Name: 
-- Module Name:    PC - Behavioral 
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

entity PC is
    Port ( PC_LdEn : in  STD_LOGIC;
           CLK : in  STD_LOGIC;
			  RST : in STD_LOGIC;
           DIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end PC;

architecture Behavioral of PC is

begin
	process
		begin
			Wait until CLK'Event and CLK='1';
			if RST = '1' then
				DOUT<="00000000000000000000000000000000";
			elsif PC_LdEn = '1' then
				DOUT<=DIN;
			end if;
	end process;
end Behavioral;

