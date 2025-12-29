----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:23:21 04/02/2024 
-- Design Name: 
-- Module Name:    ALU - Behavioral 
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
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ALU is
    Port ( A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Op : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           Res : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Zero : out  STD_LOGIC;
           Cout : out  STD_LOGIC;
           Ovf : out  STD_LOGIC);
end ALU;

architecture Behavioral of ALU is

signal result_temp : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal zero_temp : STD_LOGIC;
signal overflow_temp : STD_LOGIC;
signal carry_out_temp : STD_LOGIC_VECTOR(32 DOWNTO 0);

begin		
		process(A, B, Op)
			begin
				case Op is
					when "0000"=>--add
						result_temp<=(A+B);
					when "0001"=>--sub
						result_temp<=(A-B);
					when "0010"=>--and
						result_temp<=A and B;
					when "0011"=>--or
						result_temp<=A or B;
					when "0100"=>--not
						result_temp<=not A;
					when "1000"=>--sra
						--result_temp<=A sra 1;
						result_temp<=A(31) & A(31 DOWNTO 1);
					when "1001"=>--srl
						--result_temp<=A srl 1;
						result_temp<='0' & A(31 DOWNTO 1);
					when "1010"=>--sll
						--result_temp<=A sll 1;
						result_temp<=A(30 DOWNTO 0) & '0';
					when "1100"=>--rol
						--result_temp<=A rol 1;
						result_temp<=A(30 DOWNTO 0) & A(31);
					when "1101"=>--ror
						--result_temp<=A ror 1;
						result_temp<=A(0) & A(31 DOWNTO 1);
					when others =>
						result_temp <= (others => '0'); -- Default value for undefined operations
				end case;
			end process;
		
		zero_temp<='1' when result_temp = 0 else '0';
		overflow_temp<=(A(31) xor result_temp(31)) when
								(((A(31) xor B(31)) = '0') and (Op = "0000")) 
					 else (A(31) xor result_temp(31)) when
								(((A(31) xor B(31)) = '1') and (Op = "0001"))
					 else '0';
		carry_out_temp<=('0' & A) + ('0' & B) when Op = "0000" 
					 else "000000000000000000000000000000000";
		
		Res<=result_temp; 
      Zero<=zero_temp;
      Cout<=carry_out_temp(32);
      Ovf<=overflow_temp;
						
end Behavioral;

