library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter_tb is
-- empty entity: testbench has no ports
end counter_tb;

architecture sim of counter_tb is

    signal clk   : std_logic := '0';
    signal reset : std_logic := '0';
    signal seg   : std_logic_vector(6 downto 0);

    constant CLK_PERIOD : time := 20 ns;

begin

    -- Instantiate the unit under test (UUT)
    uut: entity work.counter_7seg
        port map (
            clk   => clk,
            reset => reset,
            seg   => seg
        );

    -- Clock generator: 50 MHz equivalent (20 ns period)
    clk <= not clk after CLK_PERIOD/2;

    -- Stimulus process
    process
    begin
        -- Assert reset for a few cycles
        reset <= '1';
        wait for 60 ns;
        reset <= '0';

        -- Let the counter run through several states
        wait for 400 ns;

        -- Assert reset mid-run to check it returns to S0
        reset <= '1';
        wait for 40 ns;
        reset <= '0';

        wait for 200 ns;

        wait;   -- stop simulation
    end process;

end sim;
