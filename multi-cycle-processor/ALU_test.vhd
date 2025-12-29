--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   11:36:36 04/03/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/ALU_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: ALU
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
USE ieee.numeric_std.ALL;
 
ENTITY ALU_test IS
END ALU_test;
 
ARCHITECTURE behavior OF ALU_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT ALU
    PORT(
         A : IN  std_logic_vector(31 downto 0);
         B : IN  std_logic_vector(31 downto 0);
         Op : IN  std_logic_vector(3 downto 0);
         Res : OUT  std_logic_vector(31 downto 0);
         Zero : OUT  std_logic;
         Cout : OUT  std_logic;
         Ovf : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal A : std_logic_vector(31 downto 0) := (others => '0');
   signal B : std_logic_vector(31 downto 0) := (others => '0');
   signal Op : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal Res : std_logic_vector(31 downto 0);
   signal Zero : std_logic;
   signal Cout : std_logic;
   signal Ovf : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
   --constant <clock>_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: ALU PORT MAP (
          A => A,
          B => B,
          Op => Op,
          Res => Res,
          Zero => Zero,
          Cout => Cout,
          Ovf => Ovf
        );

   -- Stimulus process
   stim_proc: process
   begin
		--ADD
		A <= "00000000000000000000000000000001";
		B <= "00000000000000000000000000000001";
		op <= "0000";
		wait for 10 ns;
		
		--ADD OVF
		A <= "01111111111111111111111111111111";
		B <= "00000000000000000000000000000001";
		op <= "0000";
		wait for 10 ns;
		
		--ADD CARRY OUT
		A <= "11111111111111111111111111111111";
		B <= "00000000000000000000000000000001";
		op <= "0000";
		wait for 10 ns;
      
		--SUB
		A <= "00000000000000000000000000000010";
		B <= "00000000000000000000000000000010";
		op <= "0001";
		wait for 10 ns;
		
		--SUB OVERFLOW
		A<="10000000000000000000000000000000";
		B<="00000000000000000000000000000001";
		op <= "0001";
		wait for 10 ns;
		
		--AND
		A <= "11111111111111111111111111111111";
		B <= "10101010101010101010101010101010";
		op <= "0010";
		wait for 10 ns;
		
		--OR
		A <= "11111111111111111111111111111111";
		B <= "10101010101010101010101010101010";
		op <= "0011";
		wait for 10 ns;
		
		--NOT
		A <= "00000000000000000000000000011111";
		B <= "00000000000000000000000000000000";
		op <= "0100";
		wait for 10 ns;
		
		--SHIFT RIGHT ARITH
		A <= "10000000000000000000000000000000";
		op <= "1000";
		wait for 10 ns;
		
		--SHIFT RIGHT LOGICAL
		A <= "10000000000000000000000000000000";
		op <= "1001";
		wait for 10 ns;
		
		--SHIFT LEFT LOGICAL
		A <= "01001011011001011010001011000100";
		op <= "1010";
		wait for 10 ns;
		
		--ROTATE LEFT
		A <= "10100101101100101101000101100010";
		op <= "1100";
		wait for 10 ns;
		
		--ROTATE RIGHT
		A <= "00111011110011010011010000010001";
		op <= "1101";
		wait for 10 ns;
		
		wait;
   end process;

END;
