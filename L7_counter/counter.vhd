library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity counter_7seg is
    port (
        clk   : in  std_logic;
        reset : in  std_logic;
        seg   : out std_logic_vector(6 downto 0)   -- a b c d e f g
    );
end counter_7seg;

architecture behavioral of counter_7seg is

    -- State type: one state per digit 0..9
    type state is (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9);
    signal pr_state : state;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            pr_state <= S0;
        elsif rising_edge(clk) then
            case pr_state is
                when S0 => pr_state <= S1;
                when S1 => pr_state <= S2;
                when S2 => pr_state <= S3;
                when S3 => pr_state <= S4;
                when S4 => pr_state <= S5;
                when S5 => pr_state <= S6;
                when S6 => pr_state <= S7;
                when S7 => pr_state <= S8;
                when S8 => pr_state <= S9;
                when S9 => pr_state <= S0;
            end case;
        end if;
    end process;

    -- 7-segment decoder (common cathode: '1' = segment ON)
    -- seg = "abcdefg"
    with pr_state select
        seg <= "1111110" when S0,   -- 0
               "0110000" when S1,   -- 1
               "1101101" when S2,   -- 2
               "1111001" when S3,   -- 3
               "0110011" when S4,   -- 4
               "1011011" when S5,   -- 5
               "1011111" when S6,   -- 6
               "1110000" when S7,   -- 7
               "1111111" when S8,   -- 8
               "1111011" when S9;   -- 9

end behavioral;
