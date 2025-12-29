----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    16:33:38 04/15/2024 
-- Design Name: 
-- Module Name:    PROC_top_module - Behavioral 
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

entity PROC_top_module is
    Port ( CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           ALU_OUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_ZERO : out  STD_LOGIC;
           ALU_OVF : out  STD_LOGIC;
           ALU_COUT : out  STD_LOGIC;
           MEM_OUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           INSTRUCTION : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_A : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC : out STD_LOGIC_VECTOR(31 DOWNTO 0)
           );
end PROC_top_module;

architecture Behavioral of PROC_top_module is

component DATAPATH
	Port (  branchEQ : in STD_LOGIC;
			  branchNE : in STD_LOGIC;
			  branchImmed : in  STD_LOGIC;
			  byteOP : in STD_LOGIC;
	        CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
			  PC_LdEn : in  STD_LOGIC;
			  RF_WrEn : in  STD_LOGIC;
			  RF_WrData_sel : in  STD_LOGIC;
           RF_B_sel : in  STD_LOGIC;
			  Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Bin_sel : in  STD_LOGIC;
           Mem_WrEn : in  STD_LOGIC;    
			  ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  INSTRUCTION : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEM_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end component;

component CONTROL
	Port (  byteOP : out STD_LOGIC;
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           Opcode : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  func : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  ALU_zero : in STD_LOGIC;
			  
			  branchEQ : out STD_LOGIC;
			  branchNE : out STD_LOGIC;
			  branchImmed : out  STD_LOGIC;
           PC_LdEn : out  STD_LOGIC;
           RF_WrEn : out  STD_LOGIC;
           RF_WrData_sel : out  STD_LOGIC;
           RF_B_sel : out  STD_LOGIC;
           Immed_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Bin_sel : out  STD_LOGIC;
           ALU_func : out STD_LOGIC_VECTOR(3 DOWNTO 0);
			  Mem_WrEn : out  STD_LOGIC
         );
end component;

signal branchEQ_signal : STD_LOGIC;
signal branchNE_signal : STD_LOGIC;
signal branchImmed_signal : STD_LOGIC;
signal byteOP_signal : STD_LOGIC;
signal PC_LdEn_signal : STD_LOGIC;
signal RF_WrEn_signal : STD_LOGIC;
signal RF_WrData_sel_signal : STD_LOGIC;
signal RF_B_sel_signal : STD_LOGIC;
signal Immed_sel_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal ALU_Bin_sel_signal : STD_LOGIC;
signal ALU_func_signal : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal Mem_WrEn_signal : STD_LOGIC;
signal ALU_zero_signal : STD_LOGIC;
signal Instr_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin
	
	controlMODULE : CONTROL
		port map(
			  branchEQ=>branchEQ_signal,
			  branchNE=>branchNE_signal,
			  branchImmed=>branchImmed_signal,
			  byteOP=>byteOP_signal,
			  CLK=>CLK, 
           RST=>RST, 
           Opcode=>Instr_signal(31 DOWNTO 26),
			  func=>Instr_signal(5 DOWNTO 0),
			  ALU_zero=>ALU_zero_signal,
			  
           PC_LdEn=>PC_LdEn_signal,
           RF_WrEn=>RF_WrEn_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           RF_B_sel=>RF_B_sel_signal,
           Immed_sel=>Immed_sel_signal,
           ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  Mem_WrEn=>Mem_WrEn_signal
		);
	
	datapathMODULE : DATAPATH
		port map(
			  branchEQ=>branchEQ_signal,
			  branchNE=>branchNE_signal,
			  branchImmed=>branchImmed_signal,
			  byteOP=>byteOP_signal,
	        CLK=>CLK,
           RST=>RST,
			  PC_LdEn=>PC_LdEn_signal,
           RF_WrEn=>RF_WrEn_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           RF_B_sel=>RF_B_sel_signal,
           Immed_sel=>Immed_sel_signal,
           ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  Mem_WrEn=>Mem_WrEn_signal,
           
			  ALU_out=>ALU_OUT,
			  ALU_zero=>ALU_zero_signal,
			  ALU_carry_out=>ALU_COUT, 
			  ALU_overflow=>ALU_OVF,
			  INSTRUCTION=>Instr_signal,
			  MEM_OUT=>MEM_OUT,
			  RF_A_OUT=>RF_A,
			  RF_B_OUT=>RF_B,
			  PC_OUT=>PC
		);
	
		INSTRUCTION<=Instr_signal;
		ALU_ZERO<=ALU_zero_signal;
		
end Behavioral;

