----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:40:26 06/10/2024 
-- Design Name: 
-- Module Name:    IFID_Reg - Behavioral 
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

entity IFID_Reg is
    Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end IFID_Reg;

architecture Behavioral of IFID_Reg is

begin
	process
		begin
			Wait until CLK'Event and CLK='1';
			if RST = '1' then
				data_out1<=(others=>'0');
				data_out2<=(others=>'0');
			elsif WrEn = '1' then
				data_out1<=data_in1;
				data_out2<=data_in2;
			end if;
			
	end process;

end Behavioral;

