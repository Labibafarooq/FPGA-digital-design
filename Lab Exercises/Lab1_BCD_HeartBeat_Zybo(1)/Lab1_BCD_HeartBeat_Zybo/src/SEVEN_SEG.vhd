-- SevenSeg.vhd
-- ------------------------------
--   seven segment encoder skeleton
-- ------------------------------

--
-- Notes :
--  * We don't ask for an hexadecimal decoder, only 0..9
--  * outputs are active high if Pol='1'
--    else active low (Pol='0')
--  * Order is : Segout(1)=Seg_A, ... Segout(7)=Seg_G
--
--  * Display Layout :
--
--       A=Seg(1)
--      -----
--    F|     |B=Seg(2)
--     |  G  |
--      -----
--     |     |C=Seg(3)
--    E|     |
--      -----
--        D=Seg(4)

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

-- ------------------------------
entity SEVEN_SEG is
-- ------------------------------
  port (
        Data   : in  std_logic_vector(3 downto 0);
        Pol    : in  std_logic;
        Segout : out std_logic_vector(1 to 7)
       );
end entity SEVEN_SEG;

-- -----------------------------------------------
architecture COMB of SEVEN_SEG is
-- ------------------------------------------------

signal seg_int : std_logic_vector(1 to 7);

begin

-- Combinational decoder
process(Data)
begin
    case Data is

        when "0000" => seg_int <= "1111110"; -- 0
        when "0001" => seg_int <= "0110000"; -- 1
        when "0010" => seg_int <= "1101101"; -- 2
        when "0011" => seg_int <= "1111001"; -- 3
        when "0100" => seg_int <= "0110011"; -- 4
        when "0101" => seg_int <= "1011011"; -- 5
        when "0110" => seg_int <= "1011111"; -- 6
        when "0111" => seg_int <= "1110000"; -- 7
        when "1000" => seg_int <= "1111111"; -- 8
        when "1001" => seg_int <= "1111011"; -- 9

        -- Don't care for unused values (10..15)
        when others => seg_int <= "-------";

    end case;
end process;

-- Polarity handling
Segout <= seg_int when Pol='1' else not seg_int;

end architecture COMB;
