----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:54:48 04/08/2024 
-- Design Name: 
-- Module Name:    IF_Incrementor - Behavioral 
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
use IEEE.STD_LOGIC_SIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IF_Incrementor is
    Port ( pc : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           pc_plus_4 : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end IF_Incrementor;

architecture Behavioral of IF_Incrementor is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	
	temp<=signed(pc)+4;
	pc_plus_4<=temp;
	
end Behavioral;

