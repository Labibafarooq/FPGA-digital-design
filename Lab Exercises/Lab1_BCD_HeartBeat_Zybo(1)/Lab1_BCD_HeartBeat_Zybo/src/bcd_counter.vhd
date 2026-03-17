library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.ALL;

---------------------------------------
entity BCD_COUNTER is
---------------------------------------
generic ( N : positive := 70 );   -- division factor
port (
    CLK      : in  std_logic;
    RST      : in  std_logic;
    TICK1MS  : in  std_logic;
    UNITIES  : out std_logic_vector(3 downto 0);
    TENS     : out std_logic_vector(3 downto 0)
);
end entity BCD_COUNTER;

---------------------------------------
architecture RTL of BCD_COUNTER is
---------------------------------------

-- internal counters
signal tick_cnt  : unsigned(15 downto 0) := (others => '0');
signal cnt_units : unsigned(3 downto 0) := (others => '0');
signal cnt_tens  : unsigned(3 downto 0) := (others => '0');

begin

--------------------------------------------------
-- MAIN SYNCHRONOUS PROCESS
--------------------------------------------------
process(CLK, RST)
begin

    -- asynchronous reset
    if RST = '1' then
        tick_cnt  <= (others => '0');
        cnt_units <= (others => '0');
        cnt_tens  <= (others => '0');

    elsif rising_edge(CLK) then

        -- IMPORTANT: Tick1ms is ENABLE, NOT CLOCK
        if TICK1MS = '1' then

            -- internal divider counter
            if tick_cnt = N-1 then
                tick_cnt <= (others => '0');

                -- BCD counting 00 → 99
                if cnt_units = 9 then
                    cnt_units <= (others => '0');

                    if cnt_tens = 9 then
                        cnt_tens <= (others => '0');
                    else
                        cnt_tens <= cnt_tens + 1;
                    end if;

                else
                    cnt_units <= cnt_units + 1;
                end if;

            else
                tick_cnt <= tick_cnt + 1;
            end if;

        end if;
    end if;

end process;

--------------------------------------------------
-- OUTPUT ASSIGNMENTS
--------------------------------------------------
UNITIES <= std_logic_vector(cnt_units);
TENS    <= std_logic_vector(cnt_tens);

end architecture RTL;
