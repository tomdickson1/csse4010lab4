library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.MATH_REAL.ALL;

entity binaryToBCD is
    generic (
        word_length : integer
    );
    port (
        X : in std_logic_vector(word_length-1 downto 0);
        BCD : out std_logic_vector(integer(4.0 * ceil(real(word_length) * LOG10(2.0)))-1 downto 0)
    );
end binaryToBCD;

architecture Behavioral of binaryToBCD is

constant digits : integer := integer(ceil(real(word_length) * LOG10(2.0)));
constant bits_per_digit : integer := 4;

begin
    double_dabble: process (X)
        variable working_space: std_logic_vector(4*digits + word_length - 1 downto 0);
        variable checked_digit: std_logic_vector(bits_per_digit-1 downto 0);
    begin
        working_space := (others => '0');
        working_space(word_length-1 downto 0) := X;
        for i in 0 to word_length-1 loop
            -- check for adding threes
            for d in 0 to digits-1 loop
                checked_digit := working_space(word_length + d * bits_per_digit + 3 downto word_length + d * bits_per_digit);
                if (unsigned(checked_digit) >= 5) then
                    working_space(word_length + d * bits_per_digit + 3 downto word_length + d * bits_per_digit) := checked_digit + 3;
                end if;
            end loop; 

            -- now left shift
            working_space := std_logic_vector(SHIFT_LEFT(unsigned(working_space), 1));
        end loop;
        BCD <= working_space(4*digits + word_length-1 downto word_length);
    end process;

end Behavioral;
