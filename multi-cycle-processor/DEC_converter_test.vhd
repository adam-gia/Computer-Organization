--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   17:10:25 04/14/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/DEC_converter_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: DEC_16to32_Converter
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY DEC_converter_test IS
END DEC_converter_test;
 
ARCHITECTURE behavior OF DEC_converter_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT DEC_16to32_Converter
    PORT(
         DIN : IN  std_logic_vector(15 downto 0);
         Immed_sel : IN  std_logic_vector(1 downto 0);
         DOUT : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal DIN : std_logic_vector(15 downto 0) := (others => '0');
   signal Immed_sel : std_logic_vector(1 downto 0) := (others => '0');

 	--Outputs
   signal DOUT : std_logic_vector(31 downto 0);
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 

 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: DEC_16to32_Converter PORT MAP (
          DIN => DIN,
          Immed_sel => Immed_sel,
          DOUT => DOUT
        );

   -- Clock process definitions
   
   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      
		wait for 100 ns;	
		DIN<="1101010101010101";
		Immed_sel<="00";
		wait for 100 ns;
		
		Immed_sel<="01";
		wait for 100 ns;
		
		Immed_sel<="10";
		wait for 100 ns;
	
		Immed_sel<="11";
      -- insert stimulus here 

      wait;
   end process;

END;
