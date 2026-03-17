-- bcd_top_tb
-- ---------------------------------------------------
--  Test Bench for BCD Top
-- ---------------------------------------------------
-- Self testing but not exhaustive...
-- Counts at 500 Hz so simulation is fast.
-- Note : must compile in VHDL '93 or 2001.

LIBRARY ieee;
  USE ieee.std_logic_1164.ALL;
  USE ieee.numeric_std.ALL;

entity bcd_top_tb is
end;

architecture TEST of bcd_top_tb is

constant Period : time := 20 ns; -- speed up simulation with a 100kHz clock

signal CLK      : std_logic := '0';
signal RST      : std_logic := '1';
--signal TICK1MS  : std_logic := '0';
signal  BTN, SW : std_logic_vector(3 downto 0);
signal  JB, JC : std_logic_vector(0 to 3);
signal Done : boolean;

begin

-- System Inputs
CLK <= '0' when Done else not CLK after Period / 2;
RST <= '1', '0' after Period;
--Tick1ms <= '0' when Done else not Tick1ms after 1 ms - Period, Tick1ms after 1 ms;

BTN <= "000"&RST; 

SW <= "1000"; 

-- Unit Under Test instanciation
UUT : entity work.BCD_TOP
port map ( SYSCLK      => CLK,
           BTN      => BTN,
           SW => SW, 
           JB  => JB,
           JC  => JC );

-- Control Simulation and check outputs
process begin
--   wait for 99 ms;
--   report "Checking output (should be 49).";
--   assert TENS    =x"4" report "Error on TENS"  severity warning;
--   assert UNITIES =x"9" report "Error on UNITS" severity warning;
-- 
--   wait for 4 ms;  -- 103
--   report "Checking output (should be 51)";
--   assert TENS    =x"5" report "Error on TENS"  severity warning;
--   assert UNITIES =x"1" report "Error on UNITS" severity warning;
-- 
--   wait for 100 ms;  -- 203
--   report "Checking output (should be 01)";
-- 
--   assert TENS    =x"0" report "Error on TENS"  severity warning;
--   assert UNITIES =x"1" report "Error on UNITS" severity warning;
-- 
--   report "End of test. Verify that no error was reported.";
  wait for 200 ms; 
  Done <= true;
  wait;
end process;

end;
