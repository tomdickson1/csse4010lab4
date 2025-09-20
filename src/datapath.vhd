----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.09.2025 16:28:31
-- Design Name: 
-- Module Name: datapath - Structural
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

entity datapath is
    generic (
        word_length : integer := 8
    );
    port (
        A : in std_logic_vector(word_length-1 downto 0);
        B : in std_logic_vector(word_length-1 downto 0);
        CLK : in std_logic;
        LDA : in std_logic;
        LDB : in std_logic;
        SEL_EXT_A : in std_logic;
        SEL_EXT_B : in std_logic;
        A_EQUALS_B: out std_logic;
        A_GREATER_THAN_B: out std_logic;
        RESULT : out std_logic_vector(word_length-1 downto 0)
    );
end datapath;

architecture Structural of datapath is

signal storedA, storedB, a_minus_b, b_minus_a, muxOutA, muxOutB : std_logic_vector(word_length-1 downto 0);
signal a_minus_b_pos, b_minus_a_pos: std_logic;
signal muxSelA, muxSelB : integer range 0 to 1;

begin
    registerA: entity work.genericRegister
     generic map(
        word_length => word_length
    )
     port map(
        d_in => muxOutA,
        clk_in => CLK,
        clk_en_in => LDA,
        q_out => storedA
    );    

    muxSelA <= 1 when SEL_EXT_A = '1' else 0;
    muxA: entity work.multiplexer
     generic map(
        input_width => word_length,
        number_of_inputs => 2 
    )
     port map(
        array_in => A & a_minus_b,
        input_select => muxSelA,
        output_value => muxOutA 
    );

    Asubber: entity work.NBitSubtractor
     generic map(
        bits => word_length
    )
     port map(
        A => storedA,
        B => storedB,
        S => a_minus_b,
        pos => a_minus_b_pos 
    );

    registerB: entity work.genericRegister
     generic map(
        word_length => word_length
    )
     port map(
        d_in => muxOutB,
        clk_in => CLK,
        clk_en_in => LDB,
        q_out => storedB
    );

    muxSelB <= 1 when SEL_EXT_B = '1' else 0;
    muxB: entity work.multiplexer
     generic map(
        input_width => word_length,
        number_of_inputs => 2 
    )
     port map(
        array_in => B & b_minus_a,
        input_select => muxSelB,
        output_value => muxOutB 
    );

    Bsubber: entity work.NBitSubtractor
     generic map(
        bits => word_length
    )
     port map(
        A => storedB,
        B => storedA,
        S => b_minus_a,
        pos => b_minus_a_pos 
    );

    A_EQUALS_B <= a_minus_b_pos AND b_minus_a_pos;
    A_GREATER_THAN_B <= a_minus_b_pos AND NOT b_minus_a_pos;

    -- this will only be valid for reading when the FSM controller
    -- asserts DONE
    RESULT <= storedA;

end Structural;
