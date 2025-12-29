----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:02:30 06/14/2024 
-- Design Name: 
-- Module Name:    forwardingUNIT - Behavioral 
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

entity forwardingUNIT is
	Port(
		  EXMEM_Write_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		  MEMWB_Write_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		  EXMEM_RF_WrEn : in STD_LOGIC;
		  MEMWB_RF_WrEn : in STD_LOGIC;
		  IDEX_Rs_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		  IDEX_Rt_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		  IDEX_Rd_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
		  
		  ForwardA : out STD_LOGIC_VECTOR(1 DOWNTO 0);
		  ForwardB : out STD_LOGIC_VECTOR(1 DOWNTO 0);
		  
		  --SW 
		  IDEX_MEM_WrEn : in STD_LOGIC
	);
end forwardingUNIT;

architecture Behavioral of forwardingUNIT is

begin
	process(EXMEM_Write_Reg, MEMWB_Write_Reg, EXMEM_RF_WrEn, MEMWB_RF_WrEn, IDEX_Rs_Reg, IDEX_Rt_Reg, IDEX_MEM_WrEn, IDEX_Rd_Reg)
		begin
			if(EXMEM_RF_WrEn='1' and EXMEM_Write_Reg/="00000" and EXMEM_Write_Reg=IDEX_Rs_Reg) then
				ForwardA <= "10";
			elsif(MEMWB_RF_WrEn='1' and MEMWB_Write_Reg/="00000" and 
				MEMWB_Write_Reg=IDEX_Rs_Reg) then
				ForwardA<="01";
			else
				ForwardA <= "00";
			end if;
			
			if (EXMEM_RF_WrEn='1' and EXMEM_Write_Reg/="00000" and EXMEM_Write_Reg=IDEX_Rt_Reg) then
				ForwardB <= "10";
			elsif (MEMWB_RF_WrEn='1' and MEMWB_Write_Reg/="00000" and 
				MEMWB_Write_Reg=IDEX_Rt_Reg) then
				ForwardB<="01";
			else
				ForwardB <= "00";
			end if;
			
			if (EXMEM_RF_WrEn='1' and EXMEM_Write_Reg/="00000" and EXMEM_Write_Reg=IDEX_Rd_Reg and IDEX_MEM_WrEn='1') then
				ForwardB <= "10";
			elsif (MEMWB_RF_WrEn='1' and MEMWB_Write_Reg/="00000" and 
				MEMWB_Write_Reg=IDEX_Rd_Reg and IDEX_MEM_WrEn='1') then
				ForwardB<="01";
			end if;
			
		end process;
end Behavioral;

