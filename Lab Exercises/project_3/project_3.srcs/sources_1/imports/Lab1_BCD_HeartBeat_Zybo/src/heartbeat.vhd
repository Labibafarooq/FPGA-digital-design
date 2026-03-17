library IEEE;
  use IEEE.std_logic_1164.ALL;
  use IEEE.numeric_std.ALL;


entity HEARTBEAT is
  port ( CLK        : in  std_logic;
         RST        : in  std_logic;
         TICK10US   : in  std_logic;
         LED_OUT    : out std_logic
     );
end entity HEARTBEAT;


architecture RTL of HEARTBEAT is

  signal pwm_counter      : unsigned(7 downto 0);
  signal duty_cycle       : unsigned(7 downto 0);
  signal direction        : std_logic;

begin

  process(CLK, RST)
  begin
    if RST = '1' then
      pwm_counter  <= (others => '0');
      duty_cycle   <= (others => '0');
      direction    <= '1';
      
    elsif rising_edge(CLK) then
      if TICK10US = '1' then
        
        pwm_counter <= pwm_counter + 1;
        
        if pwm_counter = 255 then
          
          if direction = '1' then
            if duty_cycle = 255 then
              direction <= '0';
            else
              duty_cycle <= duty_cycle + 1;
            end if;
          else
            if duty_cycle = 0 then
              direction <= '1';
            else
              duty_cycle <= duty_cycle - 1;
            end if;
          end if;
          
        end if;
        
      end if;
    end if;
  end process;
  
  LED_OUT <= '1' when (pwm_counter < duty_cycle) else '0';

end architecture;
