----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/09/2026 03:28:54 PM
-- Design Name: 
-- Module Name: Statemachine - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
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
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Statemachine is
    Port ( Clk : in STD_LOGIC;
           Reset : in STD_LOGIC;
           En : in STD_LOGIC;
           SSnot : in STD_LOGIC;
           SPIval : in STD_LOGIC_VECTOR (7 downto 0)
           );
end Statemachine;


architecture Behavioral of Statemachine is
type statetype is (master, idle,  sync, adrr, data, checksum, iscorrect);
signal syncReg, adrrReg, dataReg, checksumReg : STD_LOGIC_VECTOR (7 downto 0);
signal shiftregister : STD_LOGIC_VECTOR (7 downto 0);

signal State, NextState : statetype;

begin
Shiftregister <= SPIval;

StateReg : process(Clk)
begin   
    if rising_edge(Clk) then
    state <= nextstate;
    
    if En = '1' then
     case state is
        when sync =>
         syncReg <= shiftregister;
         
        when adrr =>
         adrrreg <= shiftregister;
         
        when data =>
         dataReg <= shiftregister;
         
        when checksum =>
         checksumReg <= shiftregister;
        
        when others =>
        NULL;
        
      end case;
     end if;
    end if;
 end process;
       
StateDec : process(State, En, syncReg, adrrReg, dataReg, checksumReg)
begin
nextstate <= state;

    Case state is
        when idle =>
            if En = '1' then
             nextstate <= sync;
        end if;
        
        when sync =>
            if En = '1' then
             nextstate <= adrr;
        end if;
        
        when adrr =>
            if En = '1' then
             nextstate <= data;
        end if;
        
        when data =>
            if En = '1' then
             nextstate <= checksum;
        end if;
        
        when checksum =>
        if En = '1' and checksum = (syncReg XOR adrrReg XOR dataReg) then
            nextstate <= iscorrect;
        end if;
        
        when iscorrect =>
        nextstate <= idle;
    end case;
 end process;

end Behavioral;
