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
    Port ( 
--			  branchEQ : in STD_LOGIC;
--			  branchNE : in STD_LOGIC;
--			  branchImmed : in  STD_LOGIC;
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
           
			  --TEST_instr_TEST : in STD_LOGIC_VECTOR(31 DOWNTO 0);
			  
			  ALU_out : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_zero : out STD_LOGIC;
			  ALU_carry_out : out STD_LOGIC;
			  ALU_overflow : out STD_LOGIC;
			  --INSTRUCTION : out STD_LOGIC_VECTOR(31 DOWNTO 0);
			  --MEM_OUT : out STD_LOGIC_VECTOR(31 DOWNTO 0);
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
           
end DATAPATH;

architecture Behavioral of DATAPATH is

--component branchCTRL
--	Port ( branchEQ : in STD_LOGIC;
--			  branchNE : in STD_LOGIC;
--           branchImmed : in  STD_LOGIC;
--			  ALU_zero : in STD_LOGIC;
--           PC_sel : out  STD_LOGIC);
--end component;

component IFSTAGE
	Port (  Clk : in  STD_LOGIC;
           Reset : in  STD_LOGIC;
           PC_LdEn : in  STD_LOGIC;
			  PC_input : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           ALU_REG : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           IM_sel : in  STD_LOGIC;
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
			  PC : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
			  ALU_Ain_sel : in STD_LOGIC;
           ALU_Bin_sel : in  STD_LOGIC_VECTOR(1 DOWNTO 0);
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

component Reg
	port ( CLK : in  STD_LOGIC;
			 RST : in STD_LOGIC;
          WE : in  STD_LOGIC;
          Data : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
          Dout : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
end component;

component DATAPATH_MUX
	port ( ALU_OUT : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
          ALU_REG : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
          PCSOURCE : in  STD_LOGIC;
          MUXOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
end component;

signal IF_instr : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_immed : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_A : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal DEC_RF_B : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_zero_signal : STD_LOGIC;
signal MEM_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal IM_sel_signal : STD_LOGIC;
signal Datapath_MUXOUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal PC_out_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

--REGISTERS
signal IF_REG_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal RF_A_REG_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal RF_B_REG_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal ALU_REG_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal MEM_REG_signal : STD_LOGIC_VECTOR(31 DOWNTO 0);

begin

--	bCTRL : branchCTRL 
--		port map(
--			  branchEQ=>BranchEQ,
--			  branchNE=>BranchNE,
--           branchImmed=>branchImmed,
--			  ALU_zero=>ALU_zero_signal,
--           PC_sel=>PC_sel_signal
--		);
	Dp_mux : DATAPATH_MUX
		port map(
			 ALU_OUT=>ALU_out_signal,
          ALU_REG=>ALU_REG_signal,
          PCSOURCE=>PCSource,
          MUXOUT=>Datapath_MUXOUT
		);
	
	InstrFetch : IFSTAGE
		port map(
			  Clk=>CLK,
           Reset=>RST,
           PC_LdEn=>PC_LdEn,
			  PC_input=>Datapath_MUXOUT,
           ALU_REG=>ALU_REG_signal,
           IM_sel=>IM_sel,
           Instr=>IF_instr,
			  PC_out=>PC_out_signal
		);
	
	Instr_Reg : Reg
		port map(
				CLK=>CLK,
				RST=>RST,
				WE=>instr_reg_we,
				Data=>IF_instr,
				Dout=>IF_REG_signal		
		);
		
	Decode : DECSTAGE
		port map(
			  Instr=>IF_REG_signal,
			  --Instr=>TEST_instr_TEST,
           RF_WrEn=>RF_WrEn,
           ALU_out=>ALU_REG_signal,
           MEM_out=>MEM_REG_signal,
           RF_WrData_sel=>RF_WrData_sel,
           RF_B_sel=>RF_B_sel,
           Clk=>CLK,
           Rst=>RST,
           Immed=>DEC_immed,
			  Immed_sel=>Immed_sel,
           RF_A=>DEC_RF_A,
           RF_B=>DEC_RF_B
		);
	
	RF_A_Reg : Reg
		port map(
				CLK=>CLK,
				RST=>RST,
				WE=>A_reg_we,
				Data=>DEC_RF_A,
				Dout=>RF_A_REG_signal		
		);
	RF_B_Reg : Reg
		port map(
				CLK=>CLK,
				RST=>RST,
				WE=>B_reg_we,
				Data=>DEC_RF_B,
				Dout=>RF_B_REG_signal		
		);
	
	Execute : ALUSTAGE
		port map(
			  RF_A=>RF_A_REG_signal,
           RF_B=>RF_B_REG_signal,
           Immed=>DEC_immed,
			  PC=>PC_out_signal,
			  ALU_Ain_sel=>ALU_Ain_sel,
           ALU_Bin_sel=>ALU_Bin_sel,
           ALU_func=>ALU_func,
           ALU_out=>ALU_out_signal,
			  ALU_zero=>ALU_zero_signal,
			  ALU_carry_out=>ALU_carry_out,
			  ALU_overflow=>ALU_overflow
		);
	
	ALU_Reg : Reg
		port map(
				CLK=>CLK,
				RST=>RST,
				WE=>ALU_reg_we,
				Data=>ALU_out_signal,
				Dout=>ALU_REG_signal		
		);
		
	Memory : MEMSTAGE
		port map(
			  MEM_byteOP=>byteOP,
			  CLK=>CLK,
           RST=>RST,
			  Mem_WrEn=>Mem_WrEn,
           ALU_MEM_Addr=>ALU_REG_signal,
           MEM_DataIn=>RF_B_REG_signal,
           MEM_DataOut=>MEM_out_signal
		);
		
	MEM_Reg : Reg
		port map(
				CLK=>CLK,
				RST=>RST,
				WE=>MEM_reg_we,
				Data=>MEM_out_signal,
				Dout=>MEM_REG_signal		
		);
		
	RF_A_OUT<=DEC_RF_A;
	RF_B_OUT<=DEC_RF_B;
	
	PC_OUT<=PC_out_signal;
	instr_reg_out<=IF_REG_signal;
	A_reg_out<=RF_A_REG_signal;
	B_reg_out<=RF_B_REG_signal;
	ALU_reg_out<=ALU_REG_signal;
	MEM_reg_out<=MEM_REG_signal;
	ALU_out<=ALU_out_signal;
	ALU_zero<=ALU_zero_signal;
end Behavioral;

