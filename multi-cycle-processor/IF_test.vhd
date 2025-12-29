--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   10:44:56 04/09/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/IF_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: IFSTAGE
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
 
ENTITY IF_test IS
END IF_test;
 
ARCHITECTURE behavior OF IF_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT IFSTAGE
    PORT(
         Clk : IN  std_logic;
         Reset : IN  std_logic;
         PC_LdEn : IN  std_logic;
         PC_Immed : IN  std_logic_vector(31 downto 0);
         PC_sel : IN  std_logic;
         Instr : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal Clk : std_logic := '0';
   signal Reset : std_logic := '0';
   signal PC_LdEn : std_logic := '0';
   signal PC_Immed : std_logic_vector(31 downto 0) := (others => '0');
   signal PC_sel : std_logic := '0';

 	--Outputs
   signal Instr : std_logic_vector(31 downto 0);

   -- Clock period definitions
   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: IFSTAGE PORT MAP (
          Clk => Clk,
          Reset => Reset,
          PC_LdEn => PC_LdEn,
          PC_Immed => PC_Immed,
          PC_sel => PC_sel,
          Instr => Instr
        );

   -- Clock process definitions
   Clk_process :process
   begin
		Clk <= '0';
		wait for Clk_period/2;
		Clk <= '1';
		wait for Clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      Reset<='1';
      wait for Clk_period*10;
		Reset<='0';
		
		PC_sel<='0';-- 0
		PC_LdEn<='1';
		wait until rising_edge(clk);
		
		PC_sel<='0';--4 
		PC_LdEn<='1';
		wait until rising_edge(clk);
		
		PC_sel<='0';--8
		PC_LdEn<='1';
		wait until rising_edge(clk);
		
		PC_sel<='0';--12
		PC_LdEn<='1';
		wait until rising_edge(clk);
		
		PC_sel<='0';--16
		PC_LdEn<='1';
		wait until rising_edge(clk);

      PC_sel<='1';--16+4-8=12
		PC_LdEn<='1';
		PC_Immed<="11111111111111111111111111111000";
		wait until rising_edge(clk);
		
		PC_sel<='1';--12+4-8=8
		PC_LdEn<='1';
		PC_Immed<="11111111111111111111111111111000";
		wait until rising_edge(clk);
		
		PC_LdEn<='0';
	
      wait;
   end process;

END;
