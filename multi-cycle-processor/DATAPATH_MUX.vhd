----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:03:08 05/27/2024 
-- Design Name: 
-- Module Name:    DATAPATH_MUX - Behavioral 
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

entity DATAPATH_MUX is
    Port ( ALU_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_REG : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PCSOURCE : in  STD_LOGIC;
           MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0));
end DATAPATH_MUX;

architecture Behavioral of DATAPATH_MUX is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	with PCSOURCE select temp <=
		ALU_REG when '0',
		ALU_OUT when '1',
		"11111111111111111111111111111111" when others;
	
	MUXOUT<=temp;

end Behavioral;

