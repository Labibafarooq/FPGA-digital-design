library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity BCD_COUNTER is
  generic (
    N : positive := 70      -- number of Tick1ms pulses before increment
  );
  port (
    CLK     : in  std_logic;
    RST     : in  std_logic;
    TICK1MS : in  std_logic;
    UNITIES : out std_logic_vector(3 downto 0);
    TENS    : out std_logic_vector(3 downto 0)
  );
end BCD_COUNTER;

architecture RTL of BCD_COUNTER is

  signal tick_cnt : integer range 0 to N-1 := 0;
  signal unit_reg : integer range 0 to 9   := 0;
  signal tens_reg : integer range 0 to 9   := 0;

begin

  ------------------------------------------------------------------
  -- Output mapping (BCD)
  ------------------------------------------------------------------
  UNITIES <= std_logic_vector(to_unsigned(unit_reg, 4));
  TENS    <= std_logic_vector(to_unsigned(tens_reg, 4));

  ------------------------------------------------------------------
  -- Main synchronous process
  ------------------------------------------------------------------
  process (CLK)
  begin
    if rising_edge(CLK) then

      -- RESET
      if RST = '1' then
        tick_cnt <= 0;
        unit_reg <= 0;
        tens_reg <= 0;

      -- NORMAL OPERATION
      elsif TICK1MS = '1' then

        -- Tick counter
        if tick_cnt = N-1 then
          tick_cnt <= 0;

          -- Increment BCD counter
          if unit_reg = 9 then
            unit_reg <= 0;

            if tens_reg = 9 then
              tens_reg <= 0;
            else
              tens_reg <= tens_reg + 1;
            end if;

          else
            unit_reg <= unit_reg + 1;
          end if;

        else
          tick_cnt <= tick_cnt + 1;
        end if;

      end if;
    end if;
  end process;

end RTL;
