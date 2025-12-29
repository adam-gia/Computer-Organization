----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    19:21:10 05/27/2024 
-- Design Name: 
-- Module Name:    MC_top_module - Behavioral 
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

entity MC_top_module is
		Port(
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  instr_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  A_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  B_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEM_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end MC_top_module;

architecture Behavioral of MC_top_module is

component DATAPATH
		Port ( 
			  byteOP : in STD_LOGIC;
	        CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
			  PC_LdEn : in  STD_LOGIC;
			  IM_sel : in STD_LOGIC;
			  PCSource : in STD_LOGIC;
			  RF_WrEn : in  STD_LOGIC;
			  RF_WrData_sel : in  STD_LOGIC;
           RF_B_sel : in  STD_LOGIC;
			  Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Ain_sel : in STD_LOGIC;
			  ALU_Bin_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           Mem_WrEn : in  STD_LOGIC;    
			  ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);        
			  
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  --Registers
			  instr_reg_we : in  STD_LOGIC;
			  A_reg_we : in  STD_LOGIC;
			  B_reg_we : in  STD_LOGIC;
			  ALU_reg_we : in  STD_LOGIC;
			  MEM_reg_we : in  STD_LOGIC;
			  
			  instr_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  A_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  B_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEM_reg_out : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end component;

component CONTROL_MC
		port(	  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           Opcode : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  func : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  ALU_zero : in STD_LOGIC;
			  
			  byteOP : out STD_LOGIC;
           PC_LdEn : out  STD_LOGIC;
           PCSource : out STD_LOGIC;
			  IM_sel : out STD_LOGIC;
			  RF_WrEn : out  STD_LOGIC;
           RF_WrData_sel : out  STD_LOGIC;
           RF_B_sel : out  STD_LOGIC;
           Immed_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Ain_sel : out  STD_LOGIC;
			  ALU_Bin_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_func : out STD_LOGIC_VECTOR(3 DOWNTO 0);
			  Mem_WrEn : out  STD_LOGIC;
			  
			  WE_instr : out STD_LOGIC;
			  WE_A : out STD_LOGIC;
			  WE_B : out STD_LOGIC;
			  WE_ALU : out STD_LOGIC;
			  WE_MEM : out STD_LOGIC
			  
			 );
end component;

signal byteOP_signal : STD_LOGIC;
signal PC_LdEn_signal : STD_LOGIC;
signal RF_WrEn_signal : STD_LOGIC;
signal RF_WrData_sel_signal : STD_LOGIC;
signal RF_B_sel_signal : STD_LOGIC;
signal Immed_sel_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal ALU_Bin_sel_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal ALU_Ain_sel_signal : STD_LOGIC;
signal ALU_func_signal : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal Mem_WrEn_signal : STD_LOGIC;
signal ALU_zero_signal : STD_LOGIC;
signal Instr_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal PCSource_signal : STD_LOGIC;
signal IM_sel_signal : STD_LOGIC;

signal instr_reg_we_signal : STD_LOGIC;
signal A_reg_we_signal : STD_LOGIC;
signal B_reg_we_signal : STD_LOGIC;
signal ALU_reg_we_signal : STD_LOGIC;
signal MEM_reg_we_signal : STD_LOGIC;

begin

controlFSM : CONTROL_MC
	port map(
			  CLK=>CLK,
           RST=>RST,
           Opcode=>Instr_signal(31 DOWNTO 26),
			  func=>Instr_signal(5 DOWNTO 0),
			  ALU_zero=>ALU_zero_signal,
			  
			  byteOP=>byteOP_signal,
			  
           PC_LdEn=>PC_LdEn_signal,
           PCSource=>PCSource_signal, 
			  IM_sel=>IM_sel_signal,
			  RF_WrEn=>RF_WrEn_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           RF_B_sel=>RF_B_sel_signal,
           Immed_sel=>Immed_sel_signal,
           ALU_Ain_sel=>ALU_Ain_sel_signal,
			  ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  Mem_WrEn=>Mem_WrEn_signal,
			  
			  WE_instr=>instr_reg_we_signal,
			  WE_A=>A_reg_we_signal,
			  WE_B=>B_reg_we_signal,
			  WE_ALU=>ALU_reg_we_signal,
			  WE_MEM=>MEM_reg_we_signal
			);

datapathMODULE : DATAPATH
	port map(
			  byteOP=>byteOP_signal,
	        CLK=>CLK,
           RST=>RST, 
			  PC_LdEn=>PC_LdEn_signal,
           PCSource=>PCSource_signal, 
			  IM_sel=>IM_sel_signal,
			  RF_WrEn=>RF_WrEn_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           RF_B_sel=>RF_B_sel_signal,
           Immed_sel=>Immed_sel_signal,
           ALU_Ain_sel=>ALU_Ain_sel_signal,
			  ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  Mem_WrEn=>Mem_WrEn_signal,
           
			  ALU_out=>ALU_out,
			  ALU_zero=>ALU_zero_signal,
			  ALU_carry_out=>ALU_carry_out,
			  ALU_overflow=>ALU_overflow, 
			  
			  RF_A_OUT=>RF_A_OUT,
			  RF_B_OUT=>RF_B_OUT, 
			  PC_OUT=>PC_OUT,
			  
			  --Registers
			  instr_reg_we=>instr_reg_we_signal, 
			  A_reg_we=>A_reg_we_signal, 
			  B_reg_we=>B_reg_we_signal, 
			  ALU_reg_we=>ALU_reg_we_signal, 
			  MEM_reg_we=>MEM_reg_we_signal, 
			  
			  instr_reg_out=>Instr_signal,
			  A_reg_out=>A_reg_out,
			  B_reg_out=>B_reg_out, 
			  ALU_reg_out=>ALU_reg_out, 
			  MEM_reg_out=>MEM_reg_out
			 );
			 
instr_reg_out<=Instr_signal;
ALU_zero<=ALU_zero_signal;

end Behavioral;

