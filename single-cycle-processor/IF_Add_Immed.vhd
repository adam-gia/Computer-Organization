----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:00:51 04/08/2024 
-- Design Name: 
-- Module Name:    IF_Add_Immed - Behavioral 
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
use IEEE.STD_LOGIC_SIGNED.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;


-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity IF_Add_Immed is
    Port ( immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           pc : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           pc_plus_immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end IF_Add_Immed;

architecture Behavioral of IF_Add_Immed is

signal temp : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	temp<=pc+immed;
	pc_plus_immed<=temp;
end Behavioral;

