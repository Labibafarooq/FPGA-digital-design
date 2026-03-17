library IEEE;
use IEEE.std_logic_1164.all;

entity LED_CHASER_TOP is
    port(
        sysclk : in  std_logic;
        btn    : in  std_logic_vector(1 downto 0);
        sw     : in  std_logic_vector(3 downto 0);
        leds   : out std_logic_vector(7 downto 0)   -- ⭐ 8 LEDs
    );
end entity;

architecture RTL of LED_CHASER_TOP is

signal rst : std_logic;
signal clk : std_logic;

begin

rst <= btn(0);
clk <= sysclk;

CHASER_inst : entity work.LED_CHASER
port map(
    CLK      => clk,
    RST      => rst,
    BTN      => btn(1),
    SPEED_SW => sw(0),
    LEDS     => leds
);

end architecture;
