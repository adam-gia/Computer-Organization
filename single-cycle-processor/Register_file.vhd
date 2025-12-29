----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    15:08:15 04/05/2024 
-- Design Name: 
-- Module Name:    Register_file - Behavioral 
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
library work;
use work.reg_array_pkg.all; 

entity Register_file is
    Port ( Ard1 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Ard2 : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Awr : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
           Dout1 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Dout2 : out  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Din : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           WrEn : in  STD_LOGIC;
           Clk : in  STD_LOGIC;
			  Rst : in STD_LOGIC
			 );
end Register_file;

architecture Behavioral of Register_file is
 
component Reg
	port ( CLK : in  STD_LOGIC;
			 RST : in STD_LOGIC;
          WE : in  STD_LOGIC;
          Data : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
          Dout : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
	end component;
	
component CompareModule
	port ( Ard : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
          Awr : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
          WrEn : in  STD_LOGIC;
          CompareOUT : out  STD_LOGIC
	    	);
	end component;
	
component Decoder5to32
	port ( Awr : in  STD_LOGIC_VECTOR(4 DOWNTO 0);
          Out32 : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
	end component;
	
component MUX32
	port ( registers : in reg_array;
          addr : in STD_LOGIC_VECTOR(4 DOWNTO 0);
          MUXOUT : out STD_LOGIC_VECTOR(31 DOWNTO 0)
			);
	end component;
	
component MUX2
	port ( RegData : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           DataIN : in  STD_LOGIC_VECTOR(31 DOWNTO 0);
           Compare : in  STD_LOGIC;
           DataOUT : out  STD_LOGIC_VECTOR(31 DOWNTO 0)
			 );
	end component;

signal decoderOUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal andOUT : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal regArrayDout : reg_array; 
signal mux32OUT1 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal mux32OUT2 : STD_LOGIC_VECTOR(31 DOWNTO 0);
signal compareOUT1 : STD_LOGIC;
signal compareOUT2 :  STD_LOGIC;

begin
	
	decoder : Decoder5to32
		port map(
			Awr => Awr,
			Out32 => decoderOUT
		);
	
	rgstr0 : Reg --O Register0 einai panta 0	
		port map(
			CLK=>Clk,
			RST=>Rst,
			WE=>'1',
			Data=>"00000000000000000000000000000000",
			Dout=>regArrayDout(0)
		);
		
	GEN_REG : for i in 1 to 31 generate --Upoloipoi registers
					andOUT(i)<= decoderOUT(i) and WrEN;					
					rgstr : Reg 
						port map(
							CLK=>Clk,
							RST=>Rst,
							WE=>andOUT(i),
							Data=>Din,
							Dout=>regArrayDout(i)
						);
	end generate;
	 
	mux32_1 : MUX32
		port map(
			registers=>regArrayDout,
			addr=>Ard1,
			--MUXOUT=>mux32OUT1
			MUXOUT=>Dout1
		);	
		
	mux32_2 : MUX32
		port map(
			registers=>regArrayDout,
			addr=>Ard2,
			--MUXOUT=>mux32OUT2
			MUXOUT=>Dout2
		);	
	
--	compare1 : CompareModule
--		port map(
--			Ard=>Ard1,
--			Awr=>Awr,
--			WrEn=>WrEn,
--			CompareOUT=>compareOUT1
--		);
--		
--	compare2 : CompareModule
--		port map(
--			Ard=>Ard2,
--			Awr=>Awr,
--			WrEn=>WrEn,
--			CompareOUT=>compareOUT2
--		);
--		
--	mux2_1 : MUX2
--		port map(
--			RegData=>mux32OUT1,
--			DataIN=>Din,
--			Compare=>compareOUT1,
--			DataOUT=>Dout1
--		);
--		
--	mux2_2 : MUX2
--		port map(
--			RegData=>mux32OUT2,
--			DataIN=>Din,
--			Compare=>compareOUT2,
--			DataOUT=>Dout2
--		);
	
end Behavioral;

