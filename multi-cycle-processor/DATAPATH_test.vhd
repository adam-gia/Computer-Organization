--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   18:30:34 04/15/2024
-- Design Name:   
-- Module Name:   /home/ise/ise_projects/ASK1/DATAPATH_test.vhd
-- Project Name:  ASK1
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: DATAPATH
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
 
ENTITY DATAPATH_test IS
END DATAPATH_test;
 
ARCHITECTURE behavior OF DATAPATH_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT DATAPATH
    PORT(
			TEST_instr_TEST : in STD_LOGIC_VECTOR(31 DOWNTO 0);

			branchEQ : in STD_LOGIC;
			branchNE : in STD_LOGIC;
         byteOP : IN  std_logic;
         CLK : IN  std_logic;
         RST : IN  std_logic;
         PC_LdEn : IN  std_logic;
         PC_sel : IN  std_logic;
         RF_WrEn : IN  std_logic;
         RF_WrData_sel : IN  std_logic;
         RF_B_sel : IN  std_logic;
         Immed_sel : IN  std_logic_vector(1 downto 0);
         ALU_Bin_sel : IN  std_logic;
         Mem_WrEn : IN  std_logic;
         ALU_func : IN  std_logic_vector(3 downto 0);
         ALU_out : OUT  std_logic_vector(31 downto 0);
         ALU_zero : OUT  std_logic;
         ALU_carry_out : OUT  std_logic;
         ALU_overflow : OUT  std_logic;
         INSTRUCTION : OUT  std_logic_vector(31 downto 0);
			MEM_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0)
        );
    END COMPONENT;
    

   --Inputs
	signal TEST_instr_TEST :  STD_LOGIC_VECTOR(31 DOWNTO 0);

	signal branchEQ : std_logic := '0';
	signal branchNE : std_logic := '0';
   signal byteOP : std_logic := '0';
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';
   signal PC_LdEn : std_logic := '0';
   signal PC_sel : std_logic := '0';
   signal RF_WrEn : std_logic := '0';
   signal RF_WrData_sel : std_logic := '0';
   signal RF_B_sel : std_logic := '0';
   signal Immed_sel : std_logic_vector(1 downto 0) := (others => '0');
   signal ALU_Bin_sel : std_logic := '0';
   signal Mem_WrEn : std_logic := '0';
   signal ALU_func : std_logic_vector(3 downto 0) := (others => '0');

 	--Outputs
   signal ALU_out : std_logic_vector(31 downto 0);
   signal ALU_zero : std_logic;
   signal ALU_carry_out : std_logic;
   signal ALU_overflow : std_logic;
   signal INSTRUCTION : std_logic_vector(31 downto 0);
	signal MEM_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
	signal RF_A_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
	signal RF_B_OUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
	
   -- Clock period definitions
   constant CLK_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: DATAPATH PORT MAP (
			 TEST_instr_TEST => TEST_instr_TEST,
			 branchEQ => branchEQ,
			 branchNE => branchNE,
          byteOP => byteOP,
          CLK => CLK,
          RST => RST,
          PC_LdEn => PC_LdEn,
          PC_sel => PC_sel,
          RF_WrEn => RF_WrEn,
          RF_WrData_sel => RF_WrData_sel,
          RF_B_sel => RF_B_sel,
          Immed_sel => Immed_sel,
          ALU_Bin_sel => ALU_Bin_sel,
          Mem_WrEn => Mem_WrEn,
          ALU_func => ALU_func,
          ALU_out => ALU_out,
          ALU_zero => ALU_zero,
          ALU_carry_out => ALU_carry_out,
          ALU_overflow => ALU_overflow,
          INSTRUCTION => INSTRUCTION,
			 MEM_OUT=>MEM_OUT,
			 RF_A_OUT=>RF_A_OUT,
			 RF_B_OUT=>RF_B_OUT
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
		
		--Uncomment TEST_instr_TEST in datapath.vhd--
		
		--addi r4, r0, 6
		TEST_instr_TEST<="11000000000001000000000000000110";
		PC_LdEn<='1';
		RF_B_sel<='1';
		branchEQ<='0';
		branchNE<='0';
		
		PC_sel<='0';

		byteOP<='0';
					
		RF_WrEn<='1';
		RF_WrData_sel<='0';
		Immed_sel<="01";
					
		ALU_Bin_sel<='1';
		ALU_func<="0000";--add
					
		Mem_WrEn<='0';
		
		wait for CLK_period;
		
		--addi r3, r0, 6
		
		TEST_instr_TEST<="11000000000000110000000000000110";
		wait for CLK_period;
		
		--sb r4, 10(r3)
		TEST_instr_TEST<="00011100011001000000000000001010";
		PC_sel<='0';
					
		byteOP<='1';
		
		RF_WrEn<='1';
		RF_WrData_sel<='1';
		Immed_sel<="01";
		
		ALU_Bin_sel<='1';
		ALU_func<="0000";
		
		Mem_WrEn<='0';	
		
		wait for CLK_period;
		
		--lw r5, 10(r0)
		TEST_instr_TEST<="00111100000001010000000000010000";

		PC_sel<='0';
					
		byteOP<='0';
					
		RF_WrEn<='1';
		RF_WrData_sel<='1';
		Immed_sel<="01";
					
		ALU_Bin_sel<='1';
		ALU_func<="0000";
					
		Mem_WrEn<='0';
		
		wait for CLK_period;

		
      wait;
   end process;

END;
