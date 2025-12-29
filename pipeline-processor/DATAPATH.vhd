----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    10:24:05 04/12/2024 
-- Design Name: 
-- Module Name:    DATAPATH - Behavioral 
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

entity DATAPATH is
    Port ( CLK : in  STD_LOGIC;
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
			  MEMWB_MEM_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB_ALU_out : out STD_LOGIC_VECTOR(31 DOWNTO 0);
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
           
end DATAPATH;

architecture Behavioral of DATAPATH is

component branchCTRL
	Port (  branchEQ : in STD_LOGIC;
			  branchNE : in STD_LOGIC;
           branchImmed : in  STD_LOGIC;
			  ALU_zero : in STD_LOGIC;
           PC_sel : out  STD_LOGIC);
end component;

component IFSTAGE
	Port (  Clk : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           PC_LdEn : in  STD_LOGIC;
           PC_sel : in  STD_LOGIC;
           PC_plusImmed : in STD_LOGIC_VECTOR(31 DOWNTO 0);
			  Instr : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_plus4_out : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component DECSTAGE
	Port (  Instr : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_WrEn : in  STD_LOGIC;
           --ALU_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           --MEM_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  DataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           --RF_WrData_sel : in  STD_LOGIC;
           RegDst : in STD_LOGIC;
			  Clk : in  STD_LOGIC;
           Rst : in  STD_LOGIC;
           Immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           RF_A : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  WrDst : in STD_LOGIC_VECTOR(4 DOWNTO 0);
			  WriteReg : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  RsRegister : out STD_LOGIC_VECTOR(4 DOWNTO 0);
			  RtRegister : out STD_LOGIC_VECTOR(4 DOWNTO 0)
			  );
end component;

component ALUSTAGE
	 Port ( RF_A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  EXMEM : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  MEMWB : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_Bin_sel : in  STD_LOGIC;
           ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
			  ForwardA : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
			  ForwardB : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  ALU_B : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component MEMSTAGE
	 Port ( MEM_byteOP : in STD_LOGIC;
			  CLK : in  STD_LOGIC;
           RST : in STD_LOGIC;
			  Mem_WrEn : in  STD_LOGIC;
           ALU_MEM_Addr : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_DataIn : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_DataOut : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component IFID_Reg
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end component;

component IDEX_Reg
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in3 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in4 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in5 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  data_in6 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           data_in7 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out3 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out4 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out5 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  data_out6 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  data_out7 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  --Control Signals
			  data_in8 : in  STD_LOGIC;
			  data_in9 : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
			  data_in10 : in  STD_LOGIC;
			  data_in11 : in  STD_LOGIC;
			  data_in12 : in  STD_LOGIC;
			  data_in13 : in  STD_LOGIC;
			  data_in14 : in  STD_LOGIC;
			  data_in15 : in  STD_LOGIC;
			  data_in16 : in  STD_LOGIC;
			  data_in17 : in STD_LOGIC;
			  
			  data_out8 : out  STD_LOGIC;
			  data_out9 : out  STD_LOGIC_VECTOR(3 DOWNTO 0);
			  data_out10 : out  STD_LOGIC;
			  data_out11 : out  STD_LOGIC;
			  data_out12 : out  STD_LOGIC;
			  data_out13 : out  STD_LOGIC;
			  data_out14 : out  STD_LOGIC;
			  data_out15 : out  STD_LOGIC;
			  data_out16 : out  STD_LOGIC;
			  data_out17 : out STD_LOGIC;
			  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end component;

component EXMEM_Reg
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC;
           data_in3 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in4 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in5 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           
			  data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC;
           data_out3 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out4 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out5 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
			  
			  --Control Signals
			  data_in6 : in  STD_LOGIC;
			  data_in7 : in  STD_LOGIC;
			  data_in8 : in  STD_LOGIC;
			  data_in9 : in  STD_LOGIC;
			  data_in10 : in  STD_LOGIC;
			  data_in11 : in  STD_LOGIC;
			  data_in12 : in  STD_LOGIC;
			  
			  data_out6 : out STD_LOGIC;
			  data_out7 : out  STD_LOGIC;
			  data_out8 : out  STD_LOGIC;
			  data_out9 : out  STD_LOGIC;
			  data_out10 : out  STD_LOGIC;
			  data_out11 : out  STD_LOGIC;
			  data_out12 : out  STD_LOGIC;
			  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end component;

component MEMWB_Reg
	 Port ( data_in1 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in2 : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_in3 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);          
           
			  data_out1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           data_out3 : out  STD_LOGIC_VECTOR(4 DOWNTO 0);
           
			   --Control Signals
			  data_in4 : in  STD_LOGIC;
           data_in5 : in  STD_LOGIC;
			  
			  data_out4 : out  STD_LOGIC;
           data_out5 : out  STD_LOGIC;
           			  
			  CLK : in  STD_LOGIC;
           RST : in  STD_LOGIC;
           WrEn : in  STD_LOGIC);
end component;

component IF_Add_Immed
	 Port ( immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           pc : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           pc_plus_immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
end component;

component DEC_MUX32
	Port (  ALU_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           SEL : in  STD_LOGIC;
           DOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

signal IF_instr_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal IF_PC_plus4_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_immed_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_A_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_B_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_WrReg_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal DEC_RtReg_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal DEC_RsReg_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal EX_PC_plusImmed_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_zero_signal : STD_LOGIC;
signal MEM_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal EXEC_MUX_out_signal : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal PC_sel_signal : STD_LOGIC;

signal if_id_out1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal if_id_out2 : STD_LOGIC_VECTOR(31 DOWNTO 0);

signal id_ex_out1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal id_ex_out2 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal id_ex_out3 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal id_ex_out4 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal id_ex_out5 : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal id_ex_out6 : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal id_ex_out7 : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal id_ex_out8 : STD_LOGIC;
signal id_ex_out9 : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal id_ex_out10 : STD_LOGIC;
signal id_ex_out11 : STD_LOGIC;
signal id_ex_out12 : STD_LOGIC;
signal id_ex_out13 : STD_LOGIC;
signal id_ex_out14 : STD_LOGIC;
signal id_ex_out15 : STD_LOGIC;
signal id_ex_out16 : STD_LOGIC;
signal id_ex_out17 : STD_LOGIC;

signal ex_mem_out1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ex_mem_out2 : STD_LOGIC;
signal ex_mem_out3 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ex_mem_out4 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ex_mem_out5 : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal ex_mem_out6 : STD_LOGIC;
signal ex_mem_out7 : STD_LOGIC;
signal ex_mem_out8 : STD_LOGIC;
signal ex_mem_out9 : STD_LOGIC;
signal ex_mem_out10 : STD_LOGIC;
signal ex_mem_out11 : STD_LOGIC;
signal ex_mem_out12 : STD_LOGIC;

signal mem_wb_out1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal mem_wb_out2 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal mem_wb_out3 : STD_LOGIC_VECTOR(4 DOWNTO 0);
signal mem_wb_out4 : STD_LOGIC;
signal mem_wb_out5 : STD_LOGIC;

signal pc_plus_immed_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal write_back_data_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_b_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

	bCTRL : branchCTRL 
		port map(
			  branchEQ=>ex_mem_out7,
			  branchNE=>ex_mem_out8,
           branchImmed=>ex_mem_out6,
			  ALU_zero=>ex_mem_out2,
           PC_sel=>PC_sel_signal
		);
		
	InstrFetch : IFSTAGE
		port map(
			  Clk=>CLK,
           Reset=>RST,
           PC_LdEn=>PC_LdEn,
           PC_sel=>PC_sel_signal,
			  PC_plusImmed=>ex_mem_out1,
           Instr=>IF_instr_signal,
			  PC_plus4_out=>IF_PC_plus4_out_signal
		);
	
	IFID : IFID_Reg
		port map(
			  data_in1=>IF_PC_plus4_out_signal,
           data_in2=>IF_instr_signal,
           data_out1=>if_id_out1,
           data_out2=>if_id_out2,
           
			  CLK=>CLK,
           RST=>RST,
           WrEn=>IFID_we
		);
			  
	Decode : DECSTAGE
		port map(
			  Instr=>if_id_out2,
           RF_WrEn=>mem_wb_out4,
			  DataIN=>write_back_data_signal,
           --RF_WrData_sel=>mem_wb_out5,
           RegDst=>RegDst,
			  Clk=>CLK,
           Rst=>RST,
           Immed=>DEC_immed_signal,
			  Immed_sel=>Immed_sel,
           RF_A=>DEC_RF_A_signal,
           RF_B=>DEC_RF_B_signal,
			  WrDst=>mem_wb_out3,
			  WriteReg=>DEC_WrReg_signal,
			  RtRegister=>DEC_RtReg_signal,
			  RsRegister=>DEC_RsReg_signal
		);
		
	IDEX : IDEX_Reg
		port map(
			  data_in1=>if_id_out1,
           data_in2=>DEC_RF_A_signal,
			  data_in3=>DEC_RF_B_signal,
			  data_in4=>DEC_immed_signal,
			  data_in5=>DEC_WrReg_signal,
			  data_in6=>DEC_RsReg_signal,
           data_in7=>DEC_RtReg_signal,
			  data_in8=>ALU_Bin_sel,
			  data_in9=>ALU_func,
			  data_in10=>BranchImmed,
			  data_in11=>BranchEQ,
			  data_in12=>BranchNE,
			  data_in13=>MEM_WrEn,
			  data_in14=>byteOP,
			  data_in15=>RF_WrEn,
			  data_in16=>RF_WrData_sel,
			  data_in17=>MEM_Read,
			  
			  data_out1=>id_ex_out1,
           data_out2=>id_ex_out2,
			  data_out3=>id_ex_out3,
			  data_out4=>id_ex_out4,
			  data_out5=>id_ex_out5,
			  data_out6=>id_ex_out6,
			  data_out7=>id_ex_out7,
			  data_out8=>id_ex_out8,
			  data_out9=>id_ex_out9,
			  data_out10=>id_ex_out10,
			  data_out11=>id_ex_out11,
			  data_out12=>id_ex_out12,
			  data_out13=>id_ex_out13,
			  data_out14=>id_ex_out14,
			  data_out15=>id_ex_out15,
			  data_out16=>id_ex_out16,
			  data_out17=>id_ex_out17,
           
			  CLK=>CLK,
           RST=>RST,
           WrEn=>'1'
		);
		
	Immed_add : IF_Add_Immed
		port map(
			  immed=>id_ex_out4,
			  pc=>id_ex_out1,
			  pc_plus_immed=>EX_PC_plusImmed_signal
		);
			
	Execute : ALUSTAGE
		port map(
			  RF_A=>id_ex_out2,
           RF_B=>id_ex_out3,
			  EXMEM=>ex_mem_out3,
			  MEMWB=>write_back_data_signal,
           Immed=>id_ex_out4,
           ALU_Bin_sel=>id_ex_out8,
           ALU_func=>id_ex_out9,
			  ForwardA=>ForwardA,
			  ForwardB=>ForwardB,
           ALU_out=>ALU_out_signal,
			  ALU_zero=>ALU_zero_signal,
			  ALU_carry_out=>ALU_carry_out,
			  ALU_overflow=>ALU_overflow,
			  ALU_B=>ALU_b_signal
		);
			
	EXMEM : EXMEM_Reg
		port map(
			  data_in1=>EX_PC_plusImmed_signal,
           data_in2=>ALU_zero_signal,
			  data_in3=>ALU_out_signal,
			  data_in4=>ALU_b_signal,
			  data_in5=>id_ex_out5,
           data_in6=>id_ex_out10,
			  data_in7=>id_ex_out11,
			  data_in8=>id_ex_out12,
			  data_in9=>id_ex_out13,
			  data_in10=>id_ex_out14,
			  data_in11=>id_ex_out15,
			  data_in12=>id_ex_out16,
			  			  
			  data_out1=>ex_mem_out1,
           data_out2=>ex_mem_out2,
			  data_out3=>ex_mem_out3,
			  data_out4=>ex_mem_out4,
			  data_out5=>ex_mem_out5,
			  data_out6=>ex_mem_out6,
			  data_out7=>ex_mem_out7,
			  data_out8=>ex_mem_out8,
			  data_out9=>ex_mem_out9,
			  data_out10=>ex_mem_out10,
			  data_out11=>ex_mem_out11,
			  data_out12=>ex_mem_out12,
           
			  CLK=>CLK,
           RST=>RST,
           WrEn=>'1'
		);
	
	Memory : MEMSTAGE
		port map(
			  MEM_byteOP=>ex_mem_out10,
			  CLK=>CLK,
           RST=>RST,
			  Mem_WrEn=>ex_mem_out9,
           ALU_MEM_Addr=>ex_mem_out3,
           MEM_DataIn=>ex_mem_out4,
           MEM_DataOut=>MEM_out_signal
		);
	
	MEMWB : MEMWB_Reg
		port map(
			  data_in1=>MEM_out_signal,
           data_in2=>ex_mem_out3,
			  data_in3=>ex_mem_out5,
			  data_in4=>ex_mem_out11,
			  data_in5=>ex_mem_out12,
           
			  data_out1=>mem_wb_out1,
           data_out2=>mem_wb_out2,
			  data_out3=>mem_wb_out3,
			  data_out4=>mem_wb_out4,
			  data_out5=>mem_wb_out5,
           
			  CLK=>CLK,
           RST=>RST,
           WrEn=>'1'
		);
		
	WriteBackMUX : DEC_MUX32
		port map(  
			  ALU_OUT=>mem_wb_out2,
           MEM_OUT=>mem_wb_out1,
           SEL=>mem_wb_out5,
           DOUT=>write_back_data_signal
		);
		
	PC_OUT<=IF_PC_plus4_out_signal;
	MEM_OUT<=MEM_out_signal;
	RF_A_OUT<=DEC_RF_A_signal;
	RF_B_OUT<=DEC_RF_B_signal;
	ALU_out<=ALU_out_signal;
	ALU_zero<=ALU_zero_signal;
	INSTRUCTION<=IF_instr_signal;
	
	--IFID_PC_plus4<=if_id_out1;
	IFID_Instr<=if_id_out2;
	--IDEX_RF_A<=id_ex_out2;
   --IDEX_RF_B<=id_ex_out3;
	EXMEM_PC_Immed<=ex_mem_out1;
	EXMEM_ALU_out<=ex_mem_out3;
	MEMWB_ALU_out<=mem_wb_out2;
	MEMWB_MEM_out<=mem_wb_out1;
	MEMWB_Write_Reg<=mem_wb_out3;
	EXMEM_Write_Reg<=ex_mem_out5; 
	EXMEM_RF_WrEn<=ex_mem_out11;
   MEMWB_RF_WrEn<=mem_wb_out4;
	IDEX_Rs_Reg<=id_ex_out6;
	IDEX_Rt_Reg<=id_ex_out7;
	IDEX_Rd_Reg<=id_ex_out5;
	IDEX_MEM_we<=id_ex_out13;
	IDEX_MEM_Read<=id_ex_out17;
	IFID_Rt<=if_id_out2(15 DOWNTO 11);
	IFID_Rs<=if_id_out2(25 DOWNTO 21);
	IDEX_Rd<=id_ex_out5;
	 
end Behavioral;

