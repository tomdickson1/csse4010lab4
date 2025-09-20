----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.09.2025 20:58:25
-- Design Name: 
-- Module Name: test_gcd - Behavioral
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

entity test_gcd is
--  Port ( );
end test_gcd;

architecture Behavioral of test_gcd is
    signal test_A, test_B, test_result : std_logic_vector(7 downto 0);
    signal clk : std_logic := '0';
    signal start, done : std_logic;
begin
    gcd_inst: entity work.gcd
     generic map(
        word_length => 8 
    )
     port map(
        A => test_A,
        B => test_B,
        CLK => clk,
        START => START,
        DONE => DONE,
        RESULT => test_result
    );

    clocker: process
    begin
        clk <= not clk;
        wait for 1 ps;
    end process;

    test: process
    begin
        test_A <= X"28";
        test_B <= X"07";
        wait for 1 ps;
        start <= '1';
        wait for 2 ps;
        start <= '0';
        wait;
    end process;

end Behavioral;
