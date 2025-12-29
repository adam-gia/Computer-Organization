--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   17:14:42 05/25/2024
-- Design Name:   
-- Module Name:   /home/ise/ise-projects/lab2/datapath_TEST2.vhd
-- Project Name:  lab2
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
 
ENTITY datapath_TEST2 IS
END datapath_TEST2;
 
ARCHITECTURE behavior OF datapath_TEST2 IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT DATAPATH
    PORT(
         byteOP : IN  std_logic;
         CLK : IN  std_logic;
         RST : IN  std_logic;
         PC_LdEn : IN  std_logic;
         PC_sel : IN  std_logic;
         RF_WrEn : IN  std_logic;
         RF_WrData_sel : IN  std_logic;
         RF_B_sel : IN  std_logic;
         Immed_sel : IN  std_logic_vector(1 downto 0);
         ALU_Ain_sel : IN  std_logic;
         ALU_Bin_sel : IN  std_logic_vector(1 downto 0);
         Mem_WrEn : IN  std_logic;
         ALU_func : IN  std_logic_vector(3 downto 0);
         ALU_out : OUT  std_logic_vector(31 downto 0);
         ALU_zero : OUT  std_logic;
         ALU_carry_out : OUT  std_logic;
         ALU_overflow : OUT  std_logic;
         RF_A_OUT : OUT  std_logic_vector(31 downto 0);
         RF_B_OUT : OUT  std_logic_vector(31 downto 0);
         PC_OUT : OUT  std_logic_vector(31 downto 0);
         instr_reg_we : IN  std_logic;
         A_reg_we : IN  std_logic;
         B_reg_we : IN  std_logic;
         ALU_reg_we : IN  std_logic;
         MEM_reg_we : IN  std_logic;
         instr_reg_out : OUT  std_logic_vector(31 downto 0);
         A_reg_out : OUT  std_logic_vector(31 downto 0);
         B_reg_out : OUT  std_logic_vector(31 downto 0);
         ALU_reg_out : OUT  std_logic_vector(31 downto 0);
         MEM_reg_out : OUT  std_logic_vector(31 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal byteOP : std_logic := '0';
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';
   signal PC_LdEn : std_logic := '0';
   signal PC_sel : std_logic := '0';
   signal RF_WrEn : std_logic := '0';
   signal RF_WrData_sel : std_logic := '0';
   signal RF_B_sel : std_logic := '0';
   signal Immed_sel : std_logic_vector(1 downto 0) := (others => '0');
   signal ALU_Ain_sel : std_logic := '0';
   signal ALU_Bin_sel : std_logic_vector(1 downto 0) := (others => '0');
   signal Mem_WrEn : std_logic := '0';
   signal ALU_func : std_logic_vector(3 downto 0) := (others => '0');
   signal instr_reg_we : std_logic := '0';
   signal A_reg_we : std_logic := '0';
   signal B_reg_we : std_logic := '0';
   signal ALU_reg_we : std_logic := '0';
   signal MEM_reg_we : std_logic := '0';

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
   uut: DATAPATH PORT MAP (
          byteOP => byteOP,
          CLK => CLK,
          RST => RST,
          PC_LdEn => PC_LdEn,
          PC_sel => PC_sel,
          RF_WrEn => RF_WrEn,
          RF_WrData_sel => RF_WrData_sel,
          RF_B_sel => RF_B_sel,
          Immed_sel => Immed_sel,
          ALU_Ain_sel => ALU_Ain_sel,
          ALU_Bin_sel => ALU_Bin_sel,
          Mem_WrEn => Mem_WrEn,
          ALU_func => ALU_func,
          ALU_out => ALU_out,
          ALU_zero => ALU_zero,
          ALU_carry_out => ALU_carry_out,
          ALU_overflow => ALU_overflow,
          RF_A_OUT => RF_A_OUT,
          RF_B_OUT => RF_B_OUT,
          PC_OUT => PC_OUT,
          instr_reg_we => instr_reg_we,
          A_reg_we => A_reg_we,
          B_reg_we => B_reg_we,
          ALU_reg_we => ALU_reg_we,
          MEM_reg_we => MEM_reg_we,
          instr_reg_out => instr_reg_out,
          A_reg_out => A_reg_out,
          B_reg_out => B_reg_out,
          ALU_reg_out => ALU_reg_out,
          MEM_reg_out => MEM_reg_out
        );

   -- Clock process definitions
   CLK_process :process
   begin
		CLK <= '1';
		wait for CLK_period/2;
		CLK <= '0';
		wait for CLK_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
		RST<='1';
      wait for CLK_period;	
		
		--addi r2 r0 4
		--IF
		RST<='0';
		PC_LdEN <= '1';
		PC_sel <= '0';
		ALU_Ain_sel <= '1';
		ALU_Bin_sel <= "10";
		ALU_func<= "0000";
		
		instr_reg_we<='1';
		ALU_reg_we<='0';
		
      wait for CLK_period;
		
		--DEC
		PC_LdEn<='0';
		RF_B_sel<='1';
		RF_WrEn<='0';
		Immed_sel<="01";
		A_reg_we<='1';
		B_reg_we<='1';
		ALU_reg_we<='0';
		instr_reg_we<='0';

		wait for CLK_period;
		
		--ALU
		ALU_reg_we<='1';
		A_reg_we<='0';
		B_reg_we<='0';
		ALU_Ain_sel <= '0';
		ALU_Bin_sel <= "01";
		
		wait for CLK_period;
		
		--WB
		RF_WrData_sel<='0';
		RF_WrEn<='1';
		
		ALU_reg_we<='0';

		wait for CLK_period;
		
		--add r3, r2, r0
		--IF
		PC_LdEN <= '1';
		PC_sel <= '0';
		ALU_Ain_sel <= '1';
		ALU_Bin_sel <= "10";
		ALU_func<= "0000";
		
		instr_reg_we<='1';
		ALU_reg_we<='0';
		wait for CLK_period;
		
		--DEC
		PC_LdEn<='0';
		RF_B_sel<='0';
		RF_WrEn<='0';
		A_reg_we<='1';
		B_reg_we<='1';
		ALU_reg_we<='0';
		instr_reg_we<='0';

		wait for CLK_period;
		
		--ALU
		ALU_reg_we<='1';
		A_reg_we<='0';
		B_reg_we<='0';
		ALU_Ain_sel <= '0';
		ALU_Bin_sel <= "00";
		
		wait for CLK_period;
		
		--WB
		RF_WrData_sel<='0';
		RF_WrEn<='1';
		
		ALU_reg_we<='1';
		ALU_Ain_sel <= '1';
		ALU_Bin_sel <= "10";
		ALU_func<= "0000";

		ALU_reg_we<='1';
		
		wait for CLK_period;
		
		--IF
		RF_WrEn<='0';
		PC_LdEN <= '1';
		PC_sel <= '1';
			 
		instr_reg_we<='1';
		wait for CLK_period;
      wait;
      
   end process;

END;
