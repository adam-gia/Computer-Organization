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
    Port ( branchEQ : in STD_LOGIC;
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
           
--			  TEST_instr_TEST : in STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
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
           
end DATAPATH;

architecture Behavioral of DATAPATH is

component branchCTRL
	Port ( branchEQ : in STD_LOGIC;
			  branchNE : in STD_LOGIC;
           branchImmed : in  STD_LOGIC;
			  ALU_zero : in STD_LOGIC;
           PC_sel : out  STD_LOGIC);
end component;

component IFSTAGE
	Port (  Clk : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           PC_LdEn : in  STD_LOGIC;
           PC_Immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           PC_sel : in  STD_LOGIC;
           Instr : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  PC_out : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component DECSTAGE
	Port (  Instr : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_WrEn : in  STD_LOGIC;
           ALU_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           MEM_out : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_WrData_sel : in  STD_LOGIC;
           RF_B_sel : in  STD_LOGIC;
           Clk : in  STD_LOGIC;
           Rst : in  STD_LOGIC;
           Immed : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  Immed_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
           RF_A : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			  );
end component;

component ALUSTAGE
	 Port ( RF_A : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           RF_B : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Immed : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_Bin_sel : in  STD_LOGIC;
           ALU_func : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
           ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC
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

signal IF_instr : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_immed : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_A : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_B : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_zero_signal : STD_LOGIC;
signal MEM_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

signal PC_sel_signal : STD_LOGIC;

begin

	bCTRL : branchCTRL 
		port map(
			  branchEQ=>BranchEQ,
			  branchNE=>BranchNE,
           branchImmed=>branchImmed,
			  ALU_zero=>ALU_zero_signal,
           PC_sel=>PC_sel_signal
		);
	InstrFetch : IFSTAGE
		port map(
			  Clk=>CLK,
           Reset=>RST,
           PC_LdEn=>PC_LdEn,
           PC_Immed=>DEC_immed,
           PC_sel=>PC_sel_signal,
           Instr=>IF_instr,
			  PC_out=>PC_OUT
		);
		
	Decode : DECSTAGE
		port map(
			  Instr=>IF_instr,
			  --Instr=>TEST_instr_TEST,
           RF_WrEn=>RF_WrEn,
           ALU_out=>ALU_out_signal,
           MEM_out=>MEM_out_signal,
           RF_WrData_sel=>RF_WrData_sel,
           RF_B_sel=>RF_B_sel,
           Clk=>CLK,
           Rst=>RST,
           Immed=>DEC_immed,
			  Immed_sel=>Immed_sel,
           RF_A=>DEC_RF_A,
           RF_B=>DEC_RF_B
		);
	
	Execute : ALUSTAGE
		port map(
			  RF_A=>DEC_RF_A,
           RF_B=>DEC_RF_B,
           Immed=>DEC_immed,
           ALU_Bin_sel=>ALU_Bin_sel,
           ALU_func=>ALU_func,
           ALU_out=>ALU_out_signal,
			  ALU_zero=>ALU_zero_signal,
			  ALU_carry_out=>ALU_carry_out,
			  ALU_overflow=>ALU_overflow
		);
		
	Memory : MEMSTAGE
		port map(
			  MEM_byteOP=>byteOP,
			  CLK=>CLK,
           RST=>RST,
			  Mem_WrEn=>Mem_WrEn,
           ALU_MEM_Addr=>ALU_out_signal,
           MEM_DataIn=>DEC_RF_B,
           MEM_DataOut=>MEM_out_signal
		);
	
	MEM_OUT<=MEM_out_signal;
	RF_A_OUT<=DEC_RF_A ;
	RF_B_OUT<=DEC_RF_B;
	ALU_out<=ALU_out_signal;
	ALU_zero<=ALU_zero_signal;
	INSTRUCTION<=IF_instr;
end Behavioral;

