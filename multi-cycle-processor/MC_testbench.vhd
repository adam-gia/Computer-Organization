--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   19:55:22 05/27/2024
-- Design Name:   
-- Module Name:   /home/ise/ise-projects/lab2/MC_testbench.vhd
-- Project Name:  lab2
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: MC_top_module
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
 
ENTITY MC_testbench IS
END MC_testbench;
 
ARCHITECTURE behavior OF MC_testbench IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT MC_top_module
    PORT(
         CLK : IN  std_logic;
         RST : IN  std_logic;
         ALU_out : OUT  std_logic_vector(31 downto 0);
         ALU_zero : OUT  std_logic;
         ALU_carry_out : OUT  std_logic;
         ALU_overflow : OUT  std_logic;
         RF_A_OUT : OUT  std_logic_vector(31 downto 0);
         RF_B_OUT : OUT  std_logic_vector(31 downto 0);
         PC_OUT : OUT  std_logic_vector(31 downto 0);
         instr_reg_out : OUT  std_logic_vector(31 downto 0);
         A_reg_out : OUT  std_logic_vector(31 downto 0);
         B_reg_out : OUT  std_logic_vector(31 downto 0);
         ALU_reg_out : OUT  std_logic_vector(31 downto 0);
         MEM_reg_out : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';

 	--Outputs
   signal ALU_out : std_logic_vector(31 downto 0);
   signal ALU_zero : std_logic;
   signal ALU_carry_out : std_logic;
   signal ALU_overflow : std_logic;
   signal RF_A_OUT : std_logic_vector(31 downto 0);
   signal RF_B_OUT : std_logic_vector(31 downto 0);
   signal PC_OUT : std_logic_vector(31 downto 0);
   signal instr_reg_out : std_logic_vector(31 downto 0);
   signal A_reg_out : std_logic_vector(31 downto 0);
   signal B_reg_out : std_logic_vector(31 downto 0);
   signal ALU_reg_out : std_logic_vector(31 downto 0);
   signal MEM_reg_out : std_logic_vector(31 downto 0);

   -- Clock period definitions
   constant CLK_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: MC_top_module PORT MAP (
          CLK => CLK,
          RST => RST,
          ALU_out => ALU_out,
          ALU_zero => ALU_zero,
          ALU_carry_out => ALU_carry_out,
          ALU_overflow => ALU_overflow,
          RF_A_OUT => RF_A_OUT,
          RF_B_OUT => RF_B_OUT,
          PC_OUT => PC_OUT,
          instr_reg_out => instr_reg_out,
          A_reg_out => A_reg_out,
          B_reg_out => B_reg_out,
          ALU_reg_out => ALU_reg_out,
          MEM_reg_out => MEM_reg_out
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
      wait for 100 ns;	
		RST<='0';
      wait for CLK_period*10;

      -- insert stimulus here 

      wait;
   end process;

END;
