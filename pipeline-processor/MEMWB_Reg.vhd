----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:07:53 06/10/2024 
-- Design Name: 
-- Module Name:    MEMWB_Reg - Behavioral 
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

entity MEMWB_Reg is
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in3 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);          
           
			  data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out3 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  --Control Signals
			  data_in4 : in  STD_LOGIC;
           data_in5 : in  STD_LOGIC;
			  
			  data_out4 : out  STD_LOGIC;
           data_out5 : out  STD_LOGIC;
           			  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end MEMWB_Reg;

architecture Behavioral of MEMWB_Reg is

begin
	process
		begin
			Wait until CLK'Event and CLK='1';
			if RST = '1' then
				data_out1<=(others=>'0');
				data_out2<=(others=>'0');
				data_out3<=(others=>'0');
				
				data_out4<='0';
				data_out5<='0';
				
			elsif WrEn = '1' then
				data_out1<=data_in1;
				data_out2<=data_in2;
				data_out3<=data_in3;
				
				data_out4<=data_in4;
				data_out5<=data_in5;
				
			end if;
	end process;

end Behavioral;

