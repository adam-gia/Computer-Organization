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
           
			  INSTRUCTION : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  MEM_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  IFID_Instr : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  EXMEM_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB_MEM_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  EXMEM_PC_Immed : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  ForwardA : out STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ForwardB : out STD_LOGIC_VECTOR(1 DOWNTO 0);
			  
			  EXMEM_Write_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  MEMWB_Write_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  EXMEM_RF_WrEn : out STD_LOGIC;
			  MEMWB_RF_WrEn : out STD_LOGIC;
			  IDEX_Rs_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_Rt_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0)
           );
end PROC_top_module;

architecture Behavioral of PROC_top_module is

component DATAPATH
	Port (  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
			  
			  branchEQ : in STD_LOGIC;
			  branchNE : in STD_LOGIC;
			  branchImmed : in  STD_LOGIC;
			  byteOP : in STD_LOGIC;
	        
			  PC_LdEn : in  STD_LOGIC;
			  
			  RF_WrEn : in  STD_LOGIC;
			  RF_WrData_sel : in  STD_LOGIC;
           Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
			  RegDst : in  STD_LOGIC;
			  
			  ForwardA : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ForwardB : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ALU_Bin_sel : in  STD_LOGIC;
           ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           
			  Mem_WrEn : in  STD_LOGIC;    
			  
			  INSTRUCTION : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_A_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  RF_B_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  MEM_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  --IFID_PC_plus4 : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  IFID_Instr : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  --IDEX_RF_A : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  --IDEX_RF_B : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  EXMEM_PC_Immed : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  EXMEM_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB_MEM_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  EXMEM_Write_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  MEMWB_Write_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  EXMEM_RF_WrEn : out STD_LOGIC;
			  MEMWB_RF_WrEn : out STD_LOGIC;
			  IDEX_Rs_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_Rt_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_Rd_Reg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_MEM_we : out STD_LOGIC;
			  
			  --HAZARD DETECTION
			  MEM_Read : in STD_LOGIC;
			  IDEX_MEM_Read : out STD_LOGIC;
			  IFID_we : in STD_LOGIC;
			  IFID_Rt : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IFID_Rs : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  IDEX_Rd : out STD_LOGIC_VECTOR(4 DOWNTO 0)
			 );
end component;

component CONTROL
	Port (  Opcode : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  func : in  STD_LOGIC_VECTOR(5 DOWNTO 0);
			  stall : in STD_LOGIC;
			  
           PC_LdEn : out  STD_LOGIC;
           RF_WrEn : out  STD_LOGIC;
           RF_WrData_sel : out  STD_LOGIC;
           RegDst : out  STD_LOGIC;
           Immed_sel : out  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_Bin_sel : out  STD_LOGIC;
           ALU_func : out STD_LOGIC_VECTOR(3 DOWNTO 0);
			  Mem_WrEn : out  STD_LOGIC;
			  byteOP : out STD_LOGIC;
			  branchEQ : out STD_LOGIC;
			  branchNE : out STD_LOGIC;
			  branchImmed : out  STD_LOGIC;
			  MEM_Read : out STD_LOGIC;
			  IFID_we : out STD_LOGIC
         );
end component;

component forwardingUNIT
		Port(
			  EXMEM_Write_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  MEMWB_Write_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  EXMEM_RF_WrEn : in STD_LOGIC;
			  MEMWB_RF_WrEn : in STD_LOGIC;
			  IDEX_Rs_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_Rt_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  IDEX_Rd_Reg : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  ForwardA : out STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ForwardB : out STD_LOGIC_VECTOR(1 DOWNTO 0);
			  
			  --SW 
			  IDEX_MEM_WrEn : in STD_LOGIC
			);
end component;

component hazardDetectionUNIT
		Port(
				IDEX_Rt : in STD_LOGIC_VECTOR(4 DOWNTO 0);
				IDEX_Rs : in STD_LOGIC_VECTOR(4 DOWNTO 0);
				IDEX_MEM_Read : in STD_LOGIC;
				IFID_Rt : in STD_LOGIC_VECTOR(4 DOWNTO 0);
				IFID_Rs : in STD_LOGIC_VECTOR(4 DOWNTO 0);
				
				stall : out STD_LOGIC
			
			);
end component;

component topLevelMUX
		Port(
			  sel : in STD_LOGIC;
			  
			  PC_LdEn : in  STD_LOGIC;
			  IFID_we : in STD_LOGIC;
           RF_WrEn : in  STD_LOGIC;
			  Mem_WrEn : in  STD_LOGIC;
			  
			  PC_LdEn_out : out  STD_LOGIC;
           IFID_we_out : out STD_LOGIC;
			  RF_WrEn_out : out  STD_LOGIC;
			  Mem_WrEn_out : out  STD_LOGIC
			);
end component;

signal PC_LdEn_signal : STD_LOGIC;
signal RF_WrEn_signal : STD_LOGIC;
signal RF_RegDst_signal : STD_LOGIC;
signal Immed_sel_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal ALU_Bin_sel_signal : STD_LOGIC;
signal ALU_func_signal : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal Mem_WrEn_signal : STD_LOGIC;
signal branchEQ_signal : STD_LOGIC;
signal branchNE_signal : STD_LOGIC;
signal branchImmed_signal : STD_LOGIC;
signal byteOP_signal : STD_LOGIC;
signal RF_WrData_sel_signal : STD_LOGIC;
signal forwardA_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);
signal forwardB_signal : STD_LOGIC_VECTOR(1 DOWNTO 0);

signal Instr_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal MEMWB_Write_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal EXMEM_Write_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal MEMWB_RF_WrEn_signal : STD_LOGIC;
signal EXMEM_RF_WrEn_signal : STD_LOGIC;
signal IDEX_Rs_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal IDEX_Rt_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal IDEX_Rd_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal IDEX_Rd_Reg_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal IDEX_MEM_we_signal : STD_LOGIC;

signal MEM_Read_signal : STD_LOGIC;
signal IDEX_MEM_Read_signal : STD_LOGIC;
signal IFID_we_signal : STD_LOGIC;

signal stall_signal : STD_LOGIC;

signal IFID_Rt_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal IFID_Rs_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);

signal PC_LdEn_signal_MUX : STD_LOGIC;
signal IFID_we_signal_MUX : STD_LOGIC;
signal RF_WrEn_signal_MUX : STD_LOGIC;
signal Mem_WrEn_signal_MUX : STD_LOGIC;
			  
			 
begin
	
	topMUX : topLevelMUX
		port map(
			  sel=>stall_signal,
			  
			  PC_LdEn=>PC_LdEn_signal,
			  IFID_we=>IFID_we_signal, 
           RF_WrEn=>RF_WrEn_signal, 
			  Mem_WrEn=>Mem_WrEn_signal, 
			  
			  PC_LdEn_out=>PC_LdEn_signal_MUX,
           IFID_we_out=>IFID_we_signal_MUX,
			  RF_WrEn_out=>RF_WrEn_signal_MUX,
			  Mem_WrEn_out=>Mem_WrEn_signal_MUX
		);
	
	controlMODULE : CONTROL
		port map(
			  branchEQ=>branchEQ_signal,
			  branchNE=>branchNE_signal,
			  branchImmed=>branchImmed_signal,
			  byteOP=>byteOP_signal,
           Opcode=>Instr_signal(31 DOWNTO 26),
			  func=>Instr_signal(5 DOWNTO 0),
			  
           PC_LdEn=>PC_LdEn_signal,
           RF_WrEn=>RF_WrEn_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           RegDst=>RF_RegDst_signal,
           Immed_sel=>Immed_sel_signal,
           ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  Mem_WrEn=>Mem_WrEn_signal,
			  
			  MEM_Read=>MEM_Read_signal,
			  IFID_we=>IFID_we_signal,
			  
			  stall=>stall_signal
		);
	
	datapathMODULE : DATAPATH
		port map(
			  CLK=>CLK,
           RST=>RST,
			  PC_LdEn=>PC_LdEn_signal_MUX,
           RF_WrEn=>RF_WrEn_signal_MUX,
			  RegDst=>RF_RegDst_signal,
			  Immed_sel=>Immed_sel_signal,
           ALU_Bin_sel=>ALU_Bin_sel_signal,
           ALU_func=>ALU_func_signal,
			  ForwardA=>forwardA_signal,
			  ForwardB=>forwardB_signal, 
			  Mem_WrEn=>Mem_WrEn_signal_MUX,
			  branchEQ=>branchEQ_signal,
			  branchNE=>branchNE_signal,
			  branchImmed=>branchImmed_signal,
			  byteOP=>byteOP_signal,
           RF_WrData_sel=>RF_WrData_sel_signal,
           	  		  
			  INSTRUCTION=>INSTRUCTION,
           PC_OUT=>PC_OUT,
			  RF_A_OUT=>RF_A_OUT,
			  RF_B_OUT=>RF_B_OUT,
			  ALU_out=>ALU_out,
			  ALU_zero=>ALU_zero,
			  ALU_carry_out=>ALU_carry_out, 
			  ALU_overflow=>ALU_overflow,
			  MEM_OUT=>MEM_OUT,
			  
			  IFID_Instr=>Instr_signal, 			 
			  
			  EXMEM_PC_Immed=>EXMEM_PC_Immed,
			  EXMEM_ALU_out=>EXMEM_ALU_out,
			  MEMWB_ALU_out=>MEMWB_ALU_out,
			  MEMWB_MEM_out =>MEMWB_MEM_out,
			  
			  EXMEM_Write_Reg=>EXMEM_Write_signal,
			  MEMWB_Write_Reg=>MEMWB_Write_signal,
			  EXMEM_RF_WrEn=>EXMEM_RF_WrEn_signal,
			  MEMWB_RF_WrEn=>MEMWB_RF_WrEn_signal,
			  IDEX_Rs_Reg=>IDEX_Rs_signal, 
			  IDEX_Rt_Reg=>IDEX_Rt_signal,
			  IDEX_Rd_Reg=>IDEX_Rd_Reg_signal,
			  IDEX_MEM_we=>IDEX_MEM_we_signal,
			  
			  MEM_Read=>MEM_Read_signal,
			  IDEX_MEM_Read=>IDEX_MEM_Read_signal,
			  IFID_we=>IFID_we_signal_MUX,
			  
			  IFID_Rt=>IFID_Rt_signal,
			  IFID_Rs=>IFID_Rs_signal,
			  
			  IDEX_Rd=>IDEX_Rd_signal
		);
		
	forwarding : forwardingUNIT
		port map(
				EXMEM_Write_Reg=>EXMEM_Write_signal,
				MEMWB_Write_Reg=>MEMWB_Write_signal,
				EXMEM_RF_WrEn=>EXMEM_RF_WrEn_signal,
				MEMWB_RF_WrEn=>MEMWB_RF_WrEn_signal,
				IDEX_Rs_Reg=>IDEX_Rs_signal, 
				IDEX_Rt_Reg=>IDEX_Rt_signal,
				IDEX_Rd_Reg=>IDEX_Rd_Reg_signal,

				
				ForwardA=>forwardA_signal,
				ForwardB=>forwardB_signal,
				
				IDEX_MEM_WrEn=>IDEX_MEM_we_signal
		);
		
	hazardDetection : hazardDetectionUNIT
		port map(
				IDEX_Rt=>IDEX_Rd_signal,
				IDEX_Rs=>IDEX_Rs_signal,
				IDEX_MEM_Read=>IDEX_MEM_Read_signal,
				IFID_Rt=>IFID_Rt_signal,
				IFID_Rs=>IFID_Rs_signal,
				
				stall=>stall_signal
		);

ForwardA<=forwardA_signal;
ForwardB<=forwardB_signal;
IFID_Instr<=Instr_signal;
EXMEM_Write_Reg<=EXMEM_Write_signal;
MEMWB_Write_Reg<=MEMWB_Write_signal;
EXMEM_RF_WrEn<=EXMEM_RF_WrEn_signal;
MEMWB_RF_WrEn<=MEMWB_RF_WrEn_signal;
IDEX_Rs_Reg<=IDEX_Rs_signal;
IDEX_Rt_Reg<=IDEX_Rt_signal;

end Behavioral;

