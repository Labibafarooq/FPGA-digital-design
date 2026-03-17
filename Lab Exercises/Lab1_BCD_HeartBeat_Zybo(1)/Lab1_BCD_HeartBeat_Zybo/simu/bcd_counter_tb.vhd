-- tb_bcd_counter
-- ---------------------------------------------------
--  Test Bench for BCD Counter entity
-- ---------------------------------------------------
-- Self testing but not exhaustive...
-- Counts at 500 Hz so simulation is fast.
-- Note : must compile in VHDL '93 or 2001.

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

entity bcd_counter_tb is
end;

architecture TEST of bcd_counter_tb is

constant Period : time := 10 us; -- speed up simulation with a 100kHz clock

signal CLK      : std_logic := '0';
signal RST      : std_logic := '1';
signal TICK1MS  : std_logic := '0';
signal UNITIES, TENS : std_logic_vector(3 downto 0);
signal Done : boolean;

begin

-- System Inputs
CLK <= '0' when Done else not CLK after Period / 2;
RST <= '1', '0' after Period;
Tick1ms <= '0' when Done else not Tick1ms after 1 ms - Period, Tick1ms after 1 ms;

-- Unit Under Test instanciation
UUT : entity work.BCD_COUNTER
generic map ( N => 2 )  -- division factor for Tick1ms
port map ( CLK      => CLK,
           RST      => RST,
           TICK1MS  => TICK1MS,
           UNITIES  => UNITIES,
           TENS     => TENS );

-- Control Simulation and check outputs
process begin
  wait for 99 ms;
  report "Checking output (should be 49).";
  assert TENS    =x"4" report "Error on TENS"  severity warning;
  assert UNITIES =x"9" report "Error on UNITS" severity warning;

  wait for 4 ms;  -- 103
  report "Checking output (should be 51)";
  assert TENS    =x"5" report "Error on TENS"  severity warning;
  assert UNITIES =x"1" report "Error on UNITS" severity warning;

  wait for 100 ms;  -- 203
  report "Checking output (should be 01)";

  assert TENS    =x"0" report "Error on TENS"  severity warning;
  assert UNITIES =x"1" report "Error on UNITS" severity warning;

  report "End of test. Verify that no error was reported.";
  Done <= true;
  wait;
end process;

end;
