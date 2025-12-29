----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:24:57 04/19/2024 
-- Design Name: 
-- Module Name:    branchCTRL - Behavioral 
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

entity branchCTRL is
    Port ( 
			  branchEQ : in STD_LOGIC;
			  branchNE : in STD_LOGIC;
           branchImmed : in  STD_LOGIC;
			  ALU_zero : in STD_LOGIC;
           PC_sel : out  STD_LOGIC);
end branchCTRL;

architecture Behavioral of branchCTRL is

signal Beq_signal : STD_LOGIC;
signal Bne_signal : STD_LOGIC;
signal Beq_or_Bne : STD_LOGIC;

begin
	
	Beq_signal<=BranchEQ and ALU_zero;
	Bne_signal<=BranchNE and (not ALU_zero); 
	Beq_or_Bne<= Beq_signal or Bne_signal;
	PC_sel<=Beq_or_Bne or branchImmed; 
	

end Behavioral;

