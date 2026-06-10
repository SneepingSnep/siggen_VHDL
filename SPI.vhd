----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/09/2026 01:03:17 PM
-- Design Name: 
-- Module Name: SPI - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity SPI is
Port     ( MOSI : in STD_LOGIC;
           Clk : in STD_LOGIC;
           SCKL : in STD_LOGIC;
           LD : out STD_LOGIC_VECTOR(7 downto 0);
           SSnot : in STD_LOGIC;
           Shiftregval: out std_logic_vector (7 downto 0);
           En : out std_logic
           );
end SPI;

architecture Behavioral of SPI is
signal shiftregister: std_logic_vector (7 downto 0);
signal Addresshiftreg, Datashiftreg, Syncshiftreg, Checksumshiftreg: std_logic_vector (7 downto 0);
signal CodeCounter: unsigned (7 downto 0);
signal curSSnot, clockedSSnot : std_logic; 
--signal State, nextstate : Statetype;
--type statetype is (SYNC, ADR, DATA, CHKSUM);

begin
getdata : process(SSnot)
begin
      if rising_edge(SCKL) then
        if SSnot = '0' then
            shiftregister <= shiftregister(6 downto 0) & Mosi;
         end if;
       end if;
end process;
    
    LD <= shiftregister;
    Shiftregval <= shiftregister;
    
syncSSnot : process(Clk)
begin
    if rising_edge(Clk) then
        curSSnot <= SSnot;
    end if;
end process;

syncEn : process (Clk)
begin
    if rising_edge(Clk) then
        clockedSSnot <= curSSnot;
        if (curSSnot and (not clockedSSnot)) = '1' then
            En <= '1';
        else
            En <= '0';
        end if;
    end if;
end process;
            
end Behavioral;       
        
  
