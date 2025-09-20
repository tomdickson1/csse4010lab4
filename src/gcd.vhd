library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gcd is
    generic (
        word_length : integer
    );
    port (
        A : in std_logic_vector(word_length-1 downto 0);
        B : in std_logic_vector(word_length-1 downto 0);
        CLK : in std_logic;
        START : in std_logic;
        DONE : out std_logic;
        RESULT : out std_logic_vector(word_length-1 downto 0)
    );
end gcd;

architecture Structural of gcd is

signal A_EQUALS_B, A_GREATER_THAN_B, LDA, LDB, SEL_EXT_A, SEL_EXT_B: std_logic;

begin
    controller_inst: entity work.controller
     port map(
        CLK => CLK,
        START => START,
        A_EQUALS_B => A_EQUALS_B,
        A_GREATER_THAN_B => A_GREATER_THAN_B,
        LDA => LDA,
        LDB => LDB,
        SEL_EXT_A => SEL_EXT_A,
        SEL_EXT_B => SEL_EXT_B,
        DONE => DONE
    );

    datapath_inst: entity work.datapath
     generic map(
        word_length => word_length
    )
     port map(
        A => A,
        B => B,
        CLK => CLK,
        LDA => LDA,
        LDB => LDB,
        SEL_EXT_A => SEL_EXT_A,
        SEL_EXT_B => SEL_EXT_B,
        A_EQUALS_B => A_EQUALS_B,
        A_GREATER_THAN_B => A_GREATER_THAN_B,
        RESULT => RESULT
    );

end Structural;
