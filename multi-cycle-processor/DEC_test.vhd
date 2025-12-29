--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   10:40:41 04/14/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/DEC_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: DECSTAGE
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
 
ENTITY DEC_test IS
END DEC_test;
 
ARCHITECTURE behavior OF DEC_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT DECSTAGE
    PORT(
         Instr : IN  std_logic_vector(31 downto 0);
         RF_WrEn : IN  std_logic;
         ALU_out : IN  std_logic_vector(31 downto 0);
         MEM_out : IN  std_logic_vector(31 downto 0);
         RF_WrData_sel : IN  std_logic;
         RF_B_sel : IN  std_logic;
         Clk : IN  std_logic;
         Rst : IN  std_logic;
         Immed : OUT  std_logic_vector(31 downto 0);
         Immed_sel : IN  std_logic_vector(1 downto 0);
         RF_A : OUT  std_logic_vector(31 downto 0);
         RF_B : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal Instr : std_logic_vector(31 downto 0) := (others => '0');
   signal RF_WrEn : std_logic := '0';
   signal ALU_out : std_logic_vector(31 downto 0) := (others => '0');
   signal MEM_out : std_logic_vector(31 downto 0) := (others => '0');
   signal RF_WrData_sel : std_logic := '0';
   signal RF_B_sel : std_logic := '0';
   signal Clk : std_logic := '0';
   signal Rst : std_logic := '0';
   signal Immed_sel : std_logic_vector(1 downto 0) := (others => '0');

 	--Outputs
   signal Immed : std_logic_vector(31 downto 0);
   signal RF_A : std_logic_vector(31 downto 0);
   signal RF_B : std_logic_vector(31 downto 0);

   -- Clock period definitions
   constant Clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: DECSTAGE PORT MAP (
          Instr => Instr,
          RF_WrEn => RF_WrEn,
          ALU_out => ALU_out,
          MEM_out => MEM_out,
          RF_WrData_sel => RF_WrData_sel,
          RF_B_sel => RF_B_sel,
          Clk => Clk,
          Rst => Rst,
          Immed => Immed,
          Immed_sel => Immed_sel,
          RF_A => RF_A,
          RF_B => RF_B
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
      Rst<='1';
      wait for Clk_period;
		Rst<='0';
      --00011
		
		Instr<="10000000011000010000111111110000"; --Rs=3 aka Read 1, Rd=1 aka Write, Rt=1 aka Read 2
      RF_WrEn<='1';
      ALU_out<="11111111111111111111111111111111";
      MEM_out<="11111111111111111111111111111111";
      RF_WrData_sel<='0';
      RF_B_sel<='0';
		Immed_sel<="10";
		wait until rising_edge(clk);

		Instr<="10000000001000010001011111110000"; --Rs=1 aka Read 1, Rd=1 aka Write, Rt=2 aka Read 2
      RF_WrEn<='0';
      ALU_out<="11111111111111111111111111111111";
      RF_B_sel<='0';
		Immed_sel<="11";
		wait until rising_edge(clk);

		Instr<="10000000010000000001100000110000";
		RF_WrEn<='1';
		MEM_out<="11111111111111111111111111111111";
		RF_WrData_sel<='1';
		Immed_sel<="01";
		RF_B_sel<='0';
		wait until rising_edge(clk);
		
		Instr<="10000000000000100000000000110000";
		RF_WrEn<='0';
		Immed_sel<="00";
		RF_B_sel<='0';
		wait until rising_edge(clk);
		
      wait;
   end process;

END;
