LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY HeartBeat_TOP is
    PORT
    (
        sysclk  : IN  STD_LOGIC;
        btn     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        sw      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        led     : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
    );
END entity;

ARCHITECTURE RTL OF HeartBeat_TOP IS

    signal rst, clk      : std_logic;
    signal tick10us_sig  : std_logic;

BEGIN

    --------------------------------------------------
    -- Basic assignments (given by skeleton)
    --------------------------------------------------
    rst <= btn(0);
    clk <= sysclk;

    -- Keep switches visible on LEDs (as skeleton shows)
    led(3 downto 1) <= sw(3 downto 1);

    --------------------------------------------------
    -- FDIV : generates Tick10us
    --------------------------------------------------
    U_FDIV : entity work.FDIV
        port map(
            CLK      => clk,
            RST      => rst,
            TICK1MS  => open,
            TICK10US => tick10us_sig
        );

    --------------------------------------------------
    -- HEARTBEAT : PWM LED generator
    --------------------------------------------------
    U_HEART : entity work.HEARTBEAT
        port map(
            CLK      => clk,
            RST      => rst,
            TICK10US => tick10us_sig,
            LED      => led(0)
        );

END architecture;
