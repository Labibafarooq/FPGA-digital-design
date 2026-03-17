LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY BCD_TOP IS
    PORT
    (
        sysclk  : IN  STD_LOGIC;
        btn     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        sw      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        jb      : OUT STD_LOGIC_VECTOR(0 TO 3);
        jc      : OUT STD_LOGIC_VECTOR(0 TO 3)
    );
END entity;

ARCHITECTURE RTL OF BCD_TOP IS

    ------------------------------------------------------------
    -- INTERNAL SIGNALS
    ------------------------------------------------------------
    signal rst, clk, pol, C : std_logic;
    signal HEX, HEX1, HEX2  : std_logic_vector(0 to 6);
    signal count             : unsigned(15 downto 0);

    signal tick1ms_sig : std_logic;
    signal units_sig   : std_logic_vector(3 downto 0);
    signal tens_sig    : std_logic_vector(3 downto 0);

BEGIN

    ------------------------------------------------------------
    -- BASIC SIGNAL ASSIGNMENTS
    ------------------------------------------------------------
    rst <= btn(0);
    clk <= sysclk;
    pol <= sw(3);

    ------------------------------------------------------------
    -- DISPLAY MULTIPLEX COUNTER
    ------------------------------------------------------------
    process(clk, rst)
    begin
        if rst = '1' then
            count <= (others => '0');
        elsif rising_edge(clk) then
            count <= count + 1;
        end if;
    end process;

    C <= count(15);

    ------------------------------------------------------------
    -- OUTPUT MAPPING TO PMOD
    ------------------------------------------------------------
    jb(0 to 3) <= HEX(0 to 3);
    jc(0 to 2) <= HEX(4 to 6);
    jc(3)      <= C;

    ------------------------------------------------------------
    -- 2-to-1 DISPLAY MULTIPLEXER
    ------------------------------------------------------------
    with C select
        HEX <= HEX1 when '0',
               HEX2 when others;

    ------------------------------------------------------------
    -- FDIV : Generate Tick1ms
    ------------------------------------------------------------
    U_FDIV : entity work.FDIV
        port map(
            CLK     => clk,
            RST     => rst,
            TICK1MS => tick1ms_sig
        );

    ------------------------------------------------------------
    -- BCD COUNTER
    ------------------------------------------------------------
    U_BCD : entity work.BCD_COUNTER
        generic map(
            N => 70
        )
        port map(
            CLK     => clk,
            RST     => rst,
            TICK1MS => tick1ms_sig,
            UNITIES => units_sig,
            TENS    => tens_sig
        );

    ------------------------------------------------------------
    -- SEVEN SEGMENT DECODER - UNITS
    ------------------------------------------------------------
    U_SEG_UNIT : entity work.SEVEN_SEG
        port map(
            Data   => units_sig,
            Pol    => pol,
            Segout => HEX1
        );

    ------------------------------------------------------------
    -- SEVEN SEGMENT DECODER - TENS
    ------------------------------------------------------------
    U_SEG_TENS : entity work.SEVEN_SEG
        port map(
            Data   => tens_sig,
            Pol    => pol,
            Segout => HEX2
        );

END architecture;
