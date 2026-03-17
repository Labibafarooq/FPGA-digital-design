LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY HeartBeat_TOP is
	PORT
	(
		sysclk 	: IN  STD_LOGIC;
		btn     : IN  STD_LOGIC_VECTOR(1 DOWNTO 0);
		sw      : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		led     : OUT STD_LOGIC_VECTOR(3 downto 0)
	);
END entity;

ARCHITECTURE RTL OF HeartBeat_TOP IS 

	signal rst, clk : std_logic;
	signal tick10us_sig : std_logic;

BEGIN 

	------------------------------------------------
	-- BASIC SIGNALS
	------------------------------------------------
	rst <= btn(0);
	clk <= sysclk;

	-- keep switches visible on LED[3..1]
	LED(3 downto 1) <= SW(3 downto 1);

	------------------------------------------------
	-- FDIV : GENERATE TICK10US
	------------------------------------------------
	FDIV_inst : entity work.FDIV
		port map(
			CLK      => clk,
			RST      => rst,
			TICK10US => tick10us_sig
		);

	------------------------------------------------
	-- HEARTBEAT MODULE
	------------------------------------------------
	HEART_inst : entity work.HEARTBEAT
		port map(
			CLK      => clk,
			RST      => rst,
			TICK10US => tick10us_sig,
			LED_OUT      => LED(0)
		);

END architecture;
