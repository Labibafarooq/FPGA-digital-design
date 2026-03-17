library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- =========================================
-- LED CHASER
-- =========================================
entity LED_CHASER is
    port(
        clk           : in  std_logic;
        reset         : in  std_logic;
        btn_start     : in  std_logic;
        switch_speed  : in  std_logic;
        leds          : out std_logic_vector(9 downto 0)
    );
end entity;

architecture RTL of LED_CHASER is

    -- current LED position
    signal pos       : integer range 0 to 9 := 0;

    -- direction: '1' = right, '0' = left
    signal dir       : std_logic := '1';

    -- run / stop state
    signal run       : std_logic := '0';

    -- button edge detection
    signal btn_prev  : std_logic := '0';

    -- speed counter
    signal speed_cnt : unsigned(23 downto 0) := (others => '0');
    signal tick_move : std_logic := '0';

begin

    ------------------------------------------------
    -- SPEED CONTROL PROCESS
    ------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            speed_cnt <= (others => '0');
            tick_move <= '0';

        elsif rising_edge(clk) then
            tick_move <= '0';

            if switch_speed = '0' then
                -- slow mode
                if speed_cnt = x"7FFFFF" then
                    speed_cnt <= (others => '0');
                    tick_move <= '1';
                else
                    speed_cnt <= speed_cnt + 1;
                end if;
            else
                -- fast mode
                if speed_cnt = x"1FFFFF" then
                    speed_cnt <= (others => '0');
                    tick_move <= '1';
                else
                    speed_cnt <= speed_cnt + 1;
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------
    -- MAIN CONTROL PROCESS
    ------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            pos <= 0;
            dir <= '1';
            run <= '0';
            btn_prev <= '0';

        elsif rising_edge(clk) then

            -- Edge detection for push button
            if btn_start = '1' and btn_prev = '0' then
                run <= not run;
            end if;
            btn_prev <= btn_start;

            -- Move LED when running
            if run = '1' and tick_move = '1' then
                if dir = '1' then
                    if pos = 9 then
                        dir <= '0';
                        pos <= 8;
                    else
                        pos <= pos + 1;
                    end if;
                else
                    if pos = 0 then
                        dir <= '1';
                        pos <= 1;
                    else
                        pos <= pos - 1;
                    end if;
                end if;
            end if;

        end if;
    end process;

    ------------------------------------------------
    -- LED OUTPUT (FIXED VERSION)
    ------------------------------------------------
    process(pos)
        variable tmp : std_logic_vector(9 downto 0);
    begin
        tmp := (others => '0');
        tmp(pos) := '1';
        leds <= tmp;
    end process;

end architecture;
