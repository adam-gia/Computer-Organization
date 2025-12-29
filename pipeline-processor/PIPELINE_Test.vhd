--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   09:48:40 06/17/2024
-- Design Name:   
-- Module Name:   /home/ise/ise-projects/Lab3/PIPELINE_test.vhd
-- Project Name:  Lab3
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
 
ENTITY PIPELINE_test IS
END PIPELINE_test;
 
ARCHITECTURE behavior OF PIPELINE_test IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT PROC_top_module
    PORT(
         CLK : IN  std_logic;
         RST : IN  std_logic;
         INSTRUCTION : OUT  std_logic_vector(31 downto 0);
         PC_OUT : OUT  std_logic_vector(31 downto 0);
         RF_A_OUT : OUT  std_logic_vector(31 downto 0);
         RF_B_OUT : OUT  std_logic_vector(31 downto 0);
         ALU_out : OUT  std_logic_vector(31 downto 0);
         ALU_zero : OUT  std_logic;
         ALU_carry_out : OUT  std_logic;
         ALU_overflow : OUT  std_logic;
         MEM_OUT : OUT  std_logic_vector(31 downto 0);
         IFID_Instr : OUT  std_logic_vector(31 downto 0);
         EXMEM_ALU_out : OUT  std_logic_vector(31 downto 0);
         MEMWB_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			MEMWB_MEM_out : OUT  std_logic_vector(31 downto 0);
         EXMEM_PC_Immed : OUT  std_logic_vector(31 downto 0);
         ForwardA : OUT  std_logic_vector(1 downto 0);
         ForwardB : OUT  std_logic_vector(1 downto 0);
         EXMEM_Write_Reg : OUT  std_logic_vector(4 downto 0);
         MEMWB_Write_Reg : OUT  std_logic_vector(4 downto 0);
         EXMEM_RF_WrEn : OUT  std_logic;
         MEMWB_RF_WrEn : OUT  std_logic;
         IDEX_Rs_Reg : OUT  std_logic_vector(4 downto 0);
         IDEX_Rt_Reg : OUT  std_logic_vector(4 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal CLK : std_logic := '0';
   signal RST : std_logic := '0';

 	--Outputs
   signal INSTRUCTION : std_logic_vector(31 downto 0);
   signal PC_OUT : std_logic_vector(31 downto 0);
   signal RF_A_OUT : std_logic_vector(31 downto 0);
   signal RF_B_OUT : std_logic_vector(31 downto 0);
   signal ALU_out : std_logic_vector(31 downto 0);
   signal ALU_zero : std_logic;
   signal ALU_carry_out : std_logic;
   signal ALU_overflow : std_logic;
   signal MEM_OUT : std_logic_vector(31 downto 0);
   signal IFID_Instr : std_logic_vector(31 downto 0);
   signal EXMEM_ALU_out : std_logic_vector(31 downto 0);
	signal MEMWB_ALU_out : STD_LOGIC_VECTOR(31 DOWNTO 0);
   signal MEMWB_MEM_out : std_logic_vector(31 downto 0);
   signal EXMEM_PC_Immed : std_logic_vector(31 downto 0);
   signal ForwardA : std_logic_vector(1 downto 0);
   signal ForwardB : std_logic_vector(1 downto 0);
   signal EXMEM_Write_Reg : std_logic_vector(4 downto 0);
   signal MEMWB_Write_Reg : std_logic_vector(4 downto 0);
   signal EXMEM_RF_WrEn : std_logic;
   signal MEMWB_RF_WrEn : std_logic;
   signal IDEX_Rs_Reg : std_logic_vector(4 downto 0);
   signal IDEX_Rt_Reg : std_logic_vector(4 downto 0);

   -- Clock period definitions
   constant CLK_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: PROC_top_module PORT MAP (
          CLK => CLK,
          RST => RST,
          INSTRUCTION => INSTRUCTION,
          PC_OUT => PC_OUT,
          RF_A_OUT => RF_A_OUT,
          RF_B_OUT => RF_B_OUT,
          ALU_out => ALU_out,
          ALU_zero => ALU_zero,
          ALU_carry_out => ALU_carry_out,
          ALU_overflow => ALU_overflow,
          MEM_OUT => MEM_OUT,
          IFID_Instr => IFID_Instr,
          EXMEM_ALU_out => EXMEM_ALU_out,
			 MEMWB_ALU_out => MEMWB_ALU_out,
          MEMWB_MEM_out => MEMWB_MEM_out,
          EXMEM_PC_Immed => EXMEM_PC_Immed,
          ForwardA => ForwardA,
          ForwardB => ForwardB,
          EXMEM_Write_Reg => EXMEM_Write_Reg,
          MEMWB_Write_Reg => MEMWB_Write_Reg,
          EXMEM_RF_WrEn => EXMEM_RF_WrEn,
          MEMWB_RF_WrEn => MEMWB_RF_WrEn,
          IDEX_Rs_Reg => IDEX_Rs_Reg,
          IDEX_Rt_Reg => IDEX_Rt_Reg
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
      RST<='1';
      wait for CLK_period*2;	
		
		RST<='0';
      wait for CLK_period*10;

      -- insert stimulus here 

      wait;
   end process;

END;
