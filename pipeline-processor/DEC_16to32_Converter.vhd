----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    17:46:40 04/10/2024 
-- Design Name: 
-- Module Name:    DEC_16to32_Converter - Behavioral 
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

entity DEC_16to32_Converter is
    Port ( DIN : in  STD_LOGIC_VECTOR(15 DOWNTO 0);
           Immed_sel : in STD_LOGIC_VECTOR(1 DOWNTO 0);
			  DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
				
end DEC_16to32_Converter;

architecture Behavioral of DEC_16to32_Converter is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	process(DIN, Immed_sel)
		begin
			case Immed_sel is
				when "00" => --No shift, Zero Fill
					temp(15 DOWNTO 0)<=DIN;
					temp(31 DOWNTO 16)<="0000000000000000";
				when "01" => --No shift, Sign Ext
					temp(15 DOWNTO 0)<=DIN;
					if DIN(15) = '0' then
						temp(31 DOWNTO 16)<="0000000000000000";
					elsif DIN(15) = '1' then
						temp(31 DOWNTO 16)<="1111111111111111";
					end if;
				when "10" => --Shift, Zero Fill
					temp(31 DOWNTO 16)<=DIN(15 DOWNTO 0);
					temp(15 DOWNTO 0)<="0000000000000000";
				when others => --Shift, Sing Ext
					if DIN(15) = '0' then
						temp(31 DOWNTO 18)<="00000000000000";
					elsif DIN(15) = '1' then
						temp(31 DOWNTO 18)<="11111111111111";
					end if;
			
					temp(17 DOWNTO 0)<=DIN(15 DOWNTO 0) & "00";
					end case;
	end process;
	DOUT<=temp;

end Behavioral;
 
