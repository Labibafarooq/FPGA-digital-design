library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity LED_CHASER is
    port(
        CLK          : in  std_logic;
        RST          : in  std_logic;
        BTN          : in  std_logic;
        SPEED_SW     : in  std_logic;
        LEDS         : out std_logic_vector(7 downto 0)   -- ⭐ 8 LEDs
    );
end entity;

architecture RTL of LED_CHASER is

signal pos       : integer range 0 to 7 := 0;
signal dir       : std_logic := '1';
signal run       : std_logic := '0';
signal btn_prev  : std_logic := '0';

signal speed_cnt : unsigned(23 downto 0) := (others=>'0');
signal tick_move : std_logic := '0';

begin

-- SPEED CONTROL
process(CLK,RST)
begin
    if RST='1' then
        speed_cnt <= (others=>'0');
        tick_move <= '0';

    elsif rising_edge(CLK) then
        tick_move <= '0';

        if SPEED_SW='0' then
            if speed_cnt = x"7FFFFF" then
                speed_cnt <= (others=>'0');
                tick_move <= '1';
            else
                speed_cnt <= speed_cnt + 1;
            end if;
        else
            if speed_cnt = x"1FFFFF" then
                speed_cnt <= (others=>'0');
                tick_move <= '1';
            else
                speed_cnt <= speed_cnt + 1;
            end if;
        end if;
    end if;
end process;

-- MAIN CONTROL
process(CLK,RST)
begin
    if RST='1' then
        pos <= 0;
        dir <= '1';
        run <= '0';
        btn_prev <= '0';

    elsif rising_edge(CLK) then

        if BTN='1' and btn_prev='0' then
            run <= not run;
        end if;
        btn_prev <= BTN;

        if run='1' and tick_move='1' then
            if dir='1' then
                if pos=7 then
                    dir<='0';
                    pos<=6;
                else
                    pos<=pos+1;
                end if;
            else
                if pos=0 then
                    dir<='1';
                    pos<=1;
                else
                    pos<=pos-1;
                end if;
            end if;
        end if;
    end if;
end process;

LEDS <= (others=>'0');
LEDS(pos) <= '1';

end architecture;
