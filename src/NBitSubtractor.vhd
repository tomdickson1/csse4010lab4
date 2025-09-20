----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.09.2025 14:49:50
-- Design Name: 
-- Module Name: NBitSubtractor - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity NBitSubtractor is
    generic (
        bits: INTEGER
    );
    port (
        A: in std_logic_vector(bits-1 downto 0);
        B: in std_logic_vector(bits-1 downto 0);
        S: out std_logic_vector(bits-1 downto 0);
        pos: out std_logic
    );
end NBitSubtractor;

architecture Behavioral of NBitSubtractor is

signal temp_S : std_logic_vector(bits downto 0);

begin
    temp_S <= ('0' & A) - ('0' & B);
    pos <= '0' when temp_S(bits) = '1' else '1';
    S <= temp_S(bits-1 downto 0);
end Behavioral;
