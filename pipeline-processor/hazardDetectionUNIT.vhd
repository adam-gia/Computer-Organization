----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:57:00 06/19/2024 
-- Design Name: 
-- Module Name:    hazardDetectionUNIT - Behavioral 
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

entity hazardDetectionUNIT is
	Port(
		IDEX_Rt : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		IDEX_Rs : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		IDEX_MEM_Read : in STD_LOGIC;
		IFID_Rt : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		IFID_Rs : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		
		stall : out STD_LOGIC
		
	);
end hazardDetectionUNIT;

architecture Behavioral of hazardDetectionUNIT is

begin
	process(IDEX_Rt, IDEX_Rs, IDEX_MEM_Read, IFID_Rt, IFID_Rs)
		begin
			if(IDEX_MEM_Read='1' and(IDEX_Rt=IFID_Rs or IDEX_Rt=IFID_Rt)) then
				stall<='1';
			else
				stall<='0';
			end if;
		end process;

end Behavioral;

