----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    09:57:35 06/19/2024 
-- Design Name: 
-- Module Name:    topLevelMUX - Behavioral 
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

entity topLevelMUX is
	Port(
			  sel : in STD_LOGIC;
			  
			  PC_LdEn : in  STD_LOGIC;
			  IFID_we : in STD_LOGIC;
           RF_WrEn : in  STD_LOGIC;
			  Mem_WrEn : in  STD_LOGIC;
			  
			  PC_LdEn_out : out  STD_LOGIC;
           IFID_we_out : out STD_LOGIC;
			  RF_WrEn_out : out  STD_LOGIC;
			  Mem_WrEn_out : out  STD_LOGIC
	);
end topLevelMUX;

architecture Behavioral of topLevelMUX is

begin
	process(sel, PC_LdEn, IFID_we, RF_WrEn, Mem_WrEn)
		begin
			case sel is
				when '1' =>
					PC_LdEn_out<='0';
					RF_WrEn_out<='0';
					Mem_WrEn_out<='0';
					IFID_we_out<='0';
				when others =>
					PC_LdEn_out<=PC_LdEn;
					RF_WrEn_out<=RF_WrEn;
					Mem_WrEn_out<=Mem_WrEn;
					IFID_we_out<=IFID_we;
				end case;
		end process;
end Behavioral;

