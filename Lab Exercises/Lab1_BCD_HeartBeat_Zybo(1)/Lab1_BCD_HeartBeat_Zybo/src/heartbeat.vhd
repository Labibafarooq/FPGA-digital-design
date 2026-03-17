library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- -----------------------------------
-- Entity declaration
-- -----------------------------------
entity HEARTBEAT is
    port (
        CLK      : in  std_logic;    -- System clock
        RST      : in  std_logic;    -- Asynchronous reset
        TICK10US : in  std_logic;    -- 10 µs tick from FDIV
        LED      : out std_logic     -- PWM output to LED
    );
end entity HEARTBEAT;

-- -----------------------------------
-- Architecture
-- -----------------------------------
architecture RTL of HEARTBEAT is

    -- PWM counter (0..255)
    signal pwm_cnt : unsigned(7 downto 0) := (others => '0');

    -- Duty cycle value (triangle waveform)
    signal duty    : unsigned(7 downto 0) := (others => '0');

    -- Direction of triangle ramp
    signal dir     : std_logic := '1';  -- '1' = up, '0' = down

begin

    ----------------------------------------------------------------
    -- MAIN PROCESS
    -- Generates PWM counter + triangular brightness ramp
    ----------------------------------------------------------------
    process(CLK, RST)
    begin
        if RST = '1' then
            pwm_cnt <= (others => '0');
            duty    <= (others => '0');
            dir     <= '1';

        elsif rising_edge(CLK) then

            -- Update every 10 us
            if TICK10US = '1' then

                -- PWM counter
                pwm_cnt <= pwm_cnt + 1;

                -- Update duty cycle when PWM wraps
                if pwm_cnt = 255 then
                    if dir = '1' then
                        duty <= duty + 1;
                        if duty = 255 then
                            dir <= '0';
                        end if;
                    else
                        duty <= duty - 1;
                        if duty = 0 then
                            dir <= '1';
                        end if;
                    end if;
                end if;

            end if;
        end if;
    end process;

    ----------------------------------------------------------------
    -- PWM comparator
    ----------------------------------------------------------------
    LED <= '1' when pwm_cnt < duty else '0';

end architecture RTL;
