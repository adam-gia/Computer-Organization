----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:04:51 06/10/2024 
-- Design Name: 
-- Module Name:    EXMEM_Reg - Behavioral 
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

entity EXMEM_Reg is
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC;
           data_in3 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in4 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in5 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           
			  data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC;
           data_out3 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out4 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out5 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  --Control Signals
			  data_in6 : in  STD_LOGIC;
			  data_in7 : in  STD_LOGIC;
			  data_in8 : in  STD_LOGIC;
			  data_in9 : in  STD_LOGIC;
			  data_in10 : in  STD_LOGIC;
			  data_in11 : in  STD_LOGIC;
			  data_in12 : in  STD_LOGIC;
			  
			  data_out6 : out STD_LOGIC;
			  data_out7 : out  STD_LOGIC;
			  data_out8 : out  STD_LOGIC;
			  data_out9 : out  STD_LOGIC;
			  data_out10 : out  STD_LOGIC;
			  data_out11 : out  STD_LOGIC;
			  data_out12 : out  STD_LOGIC;
			  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end EXMEM_Reg;

architecture Behavioral of EXMEM_Reg is

begin
	process
		begin
			Wait until CLK'Event and CLK='1';
			if RST = '1' then
				data_out1<=(others=>'0');
				data_out2<='0';
				data_out3<=(others=>'0');
				data_out4<=(others=>'0');
				data_out5<=(others=>'0');
				
				data_out6<='0';
				data_out7<='0';
				data_out8<='0';
				data_out9<='0';
				data_out10<='0';
				data_out11<='0';
				data_out12<='0';
				
			elsif WrEn = '1' then
				data_out1<=data_in1;
				data_out2<=data_in2;
				data_out3<=data_in3;
				data_out4<=data_in4;
				data_out5<=data_in5;
				
				data_out6<=data_in6;
				data_out7<=data_in7;
				data_out8<=data_in8;
				data_out9<=data_in9;
				data_out10<=data_in10;
				data_out11<=data_in11;
				data_out12<=data_in12;
			end if;
	end process;

end Behavioral;

