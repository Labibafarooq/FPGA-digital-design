library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity led_chaser_tb is
end entity;

architecture TB of led_chaser_tb is

    signal clk  : std_logic := '0';
    signal rst  : std_logic := '1';
    signal btn  : std_logic := '0';
    signal sw   : std_logic := '0';
    signal leds : std_logic_vector(9 downto 0);

begin

    -- DUT
    UUT : entity work.LED_CHASER
        port map(
            clk => clk,
            reset => rst,
            btn_start => btn,
            switch_speed => sw,
            leds => leds
        );

    -- clock
    clk <= not clk after 10 ns;

    -- stimulus
    process
    begin
        wait for 50 ns;
        rst <= '0';

        wait for 50 ns;
        btn <= '1';
        wait for 20 ns;
        btn <= '0';

        wait for 5 ms;
        sw <= '1';

        wait for 5 ms;
        btn <= '1';
        wait for 20 ns;
        btn <= '0';

        wait;
    end process;

end architecture;
