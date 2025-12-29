--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   17:05:04 04/15/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/PROC_top_module_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: PROC_top_module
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
 
ENTITY PROC_top_module_test IS
END PROC_top_module_test;
 
ARCHITECTURE behavior OF PROC_top_module_test IS 
  
    -- Component Declaration for the Unit Under Test (UUT)
  
    COMPONENT PROC_top_module
    PORT(
         CLK : IN  std_logic;
         RST : IN  std_logic;
         ALU_OUT : OUT  std_logic_vector(31 downto 0);
         ALU_ZERO : OUT  std_logic;
         ALU_OVF : OUT  std_logic;
         ALU_COUT : OUT  std_logic;
         MEM_OUT : OUT  std_logic_vector(31 downto 0);
         INSTRUCTION : OUT  std_logic_vector(31 downto 0);
         RF_A : OUT  std_logic_vector(31 downto 0);
         RF_B : OUT  std_logic_vector(31 downto 0);
			PC : out STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;
    

   --Inputs
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';

 	--Outputs
   signal ALU_OUT : std_logic_vector(31 downto 0);
   signal ALU_ZERO : std_logic;
   signal ALU_OVF : std_logic;
   signal ALU_COUT : std_logic;
   signal MEM_OUT : std_logic_vector(31 downto 0);
   signal INSTRUCTION : std_logic_vector(31 downto 0);
   signal RF_A : std_logic_vector(31 downto 0);
   signal RF_B : std_logic_vector(31 downto 0);
	signal PC : STD_LOGIC_VECTOR(31 DOWNTO 0);

   -- Clock period definitions
   constant CLK_period : time := 100 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: PROC_top_module PORT MAP (
          CLK => CLK,
          RST => RST,
          ALU_OUT => ALU_OUT,
          ALU_ZERO => ALU_ZERO,
          ALU_OVF => ALU_OVF,
          ALU_COUT => ALU_COUT,
          MEM_OUT => MEM_OUT,
          INSTRUCTION => INSTRUCTION,
          RF_A => RF_A,
          RF_B => RF_B,
			 PC=>PC
        );
 
   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
		RST<='1';
		wait for CLK_period*10;	
		RST<='0';
		
      wait for CLK_period*50;

      -- insert stimulus here 

      wait;
   end process;

END;
