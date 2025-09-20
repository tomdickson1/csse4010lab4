----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.09.2025 20:34:06
-- Design Name: 
-- Module Name: test_binaryToBCD - Behavioral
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

entity test_binaryToBCD is
--  Port ( );
end test_binaryToBCD;

architecture Behavioral of test_binaryToBCD is

    signal X : std_logic_vector(7 downto 0) := X"00";
    signal BCD : std_logic_vector(11 downto 0);
begin
    binaryToBCD_inst: entity work.binaryToBCD
     generic map(
        word_length => 8
    )
     port map(
        X => X,
        BCD => BCD
    );

    test: process
    begin
        for i in 0 to 255 loop
            X <= X + '1';
            wait for 1 ps;
        end loop;
        wait;
    end process;


end Behavioral;
