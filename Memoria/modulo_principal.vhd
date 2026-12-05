library ieee;
use ieee.std_logic_1164.all;

entity modulo_principal is
	port
	(
		address     : in  std_logic_vector(7 downto 0); -- SW0 a SW7
		data_in     : in  std_logic_vector(7 downto 0); -- Dipswitch externo
		writn       : in  std_logic;                    -- SW8
		reset       : in  std_logic;                    -- SW9
		clock       : in  std_logic;                    -- PIN_G21
		port_in_00  : in  std_logic_vector(7 downto 0);
		port_in_01  : in  std_logic_vector(7 downto 0);
		port_in_02  : in  std_logic_vector(7 downto 0);
		port_in_03  : in  std_logic_vector(7 downto 0);
		port_in_04  : in  std_logic_vector(7 downto 0);
		port_in_05  : in  std_logic_vector(7 downto 0);
		port_in_06  : in  std_logic_vector(7 downto 0);
		port_in_07  : in  std_logic_vector(7 downto 0);
		port_in_08  : in  std_logic_vector(7 downto 0);
		port_in_09  : in  std_logic_vector(7 downto 0);
		port_in_10  : in  std_logic_vector(7 downto 0);
		port_in_11  : in  std_logic_vector(7 downto 0);
		port_in_12  : in  std_logic_vector(7 downto 0);
		port_in_13  : in  std_logic_vector(7 downto 0);
		port_in_14  : in  std_logic_vector(7 downto 0);
		port_in_15  : in  std_logic_vector(7 downto 0);
		port_out_00 : out std_logic_vector(7 downto 0);
		port_out_01 : out std_logic_vector(7 downto 0);
		port_out_02 : out std_logic_vector(7 downto 0);
		port_out_03 : out std_logic_vector(7 downto 0);
		port_out_04 : out std_logic_vector(7 downto 0);
		port_out_05 : out std_logic_vector(7 downto 0);
		port_out_06 : out std_logic_vector(7 downto 0);
		port_out_07 : out std_logic_vector(7 downto 0);
		port_out_08 : out std_logic_vector(7 downto 0);
		port_out_09 : out std_logic_vector(7 downto 0);
		port_out_10 : out std_logic_vector(7 downto 0);
		port_out_11 : out std_logic_vector(7 downto 0);
		port_out_12 : out std_logic_vector(7 downto 0);
		port_out_13 : out std_logic_vector(7 downto 0);
		port_out_14 : out std_logic_vector(7 downto 0);
		port_out_15 : out std_logic_vector(7 downto 0);
		data_out    : out std_logic_vector(7 downto 0);
		HEX3        : out std_logic_vector(6 downto 0); -- data_out alto
		HEX2        : out std_logic_vector(6 downto 0); -- data_out bajo
		HEX1        : out std_logic_vector(6 downto 0); -- address alto
		HEX0        : out std_logic_vector(6 downto 0)  -- address bajo
	);
end modulo_principal;

architecture arch_modulo_principal of modulo_principal is

	component control_memoria is
		port
		(
			address      : in  std_logic_vector(7 downto 0);
			data_in      : in  std_logic_vector(7 downto 0);
			writn        : in  std_logic;
			clock        : in  std_logic;
			reset        : in  std_logic;
			rom_data_out : in  std_logic_vector(7 downto 0);
			ram_data_out : in  std_logic_vector(7 downto 0);
			port_in_00   : in  std_logic_vector(7 downto 0);
			port_in_01   : in  std_logic_vector(7 downto 0);
			port_in_02   : in  std_logic_vector(7 downto 0);
			port_in_03   : in  std_logic_vector(7 downto 0);
			port_in_04   : in  std_logic_vector(7 downto 0);
			port_in_05   : in  std_logic_vector(7 downto 0);
			port_in_06   : in  std_logic_vector(7 downto 0);
			port_in_07   : in  std_logic_vector(7 downto 0);
			port_in_08   : in  std_logic_vector(7 downto 0);
			port_in_09   : in  std_logic_vector(7 downto 0);
			port_in_10   : in  std_logic_vector(7 downto 0);
			port_in_11   : in  std_logic_vector(7 downto 0);
			port_in_12   : in  std_logic_vector(7 downto 0);
			port_in_13   : in  std_logic_vector(7 downto 0);
			port_in_14   : in  std_logic_vector(7 downto 0);
			port_in_15   : in  std_logic_vector(7 downto 0);
			port_out_00  : out std_logic_vector(7 downto 0);
			port_out_01  : out std_logic_vector(7 downto 0);
			port_out_02  : out std_logic_vector(7 downto 0);
			port_out_03  : out std_logic_vector(7 downto 0);
			port_out_04  : out std_logic_vector(7 downto 0);
			port_out_05  : out std_logic_vector(7 downto 0);
			port_out_06  : out std_logic_vector(7 downto 0);
			port_out_07  : out std_logic_vector(7 downto 0);
			port_out_08  : out std_logic_vector(7 downto 0);
			port_out_09  : out std_logic_vector(7 downto 0);
			port_out_10  : out std_logic_vector(7 downto 0);
			port_out_11  : out std_logic_vector(7 downto 0);
			port_out_12  : out std_logic_vector(7 downto 0);
			port_out_13  : out std_logic_vector(7 downto 0);
			port_out_14  : out std_logic_vector(7 downto 0);
			port_out_15  : out std_logic_vector(7 downto 0);
			data_out     : out std_logic_vector(7 downto 0)
		);
	end component;

	component rom_programa is
		port
		(
			address  : in  std_logic_vector(7 downto 0);
			clock    : in  std_logic;
			data_out : out std_logic_vector(7 downto 0)
		);
	end component;

	component ram_datos is
		port
		(
			address  : in  std_logic_vector(7 downto 0);
			data_in  : in  std_logic_vector(7 downto 0);
			writn    : in  std_logic;
			clock    : in  std_logic;
			data_out : out std_logic_vector(7 downto 0)
		);
	end component;

	component deco_display is
		port
		(
			data_in  : in  std_logic_vector(7 downto 0);
			seg_high : out std_logic_vector(6 downto 0);
			seg_low  : out std_logic_vector(6 downto 0)
		);
	end component;

	signal mem_data_out : std_logic_vector(7 downto 0);
	signal rom_data     : std_logic_vector(7 downto 0);
	signal ram_data     : std_logic_vector(7 downto 0);

begin

	data_out <= mem_data_out;

	U_ROM : rom_programa
		port map (
			address  => address,
			clock    => clock,
			data_out => rom_data
		);

	U_RAM : ram_datos
		port map (
			address  => address,
			data_in  => data_in,
			writn    => writn,
			clock    => clock,
			data_out => ram_data
		);

	U_MEM : control_memoria
		port map (
			address      => address,
			data_in      => data_in,
			writn        => writn,
			clock        => clock,
			reset        => reset,
			rom_data_out => rom_data,
			ram_data_out => ram_data,
			port_in_00   => port_in_00,
			port_in_01   => port_in_01,
			port_in_02   => port_in_02,
			port_in_03   => port_in_03,
			port_in_04   => port_in_04,
			port_in_05   => port_in_05,
			port_in_06   => port_in_06,
			port_in_07   => port_in_07,
			port_in_08   => port_in_08,
			port_in_09   => port_in_09,
			port_in_10   => port_in_10,
			port_in_11   => port_in_11,
			port_in_12   => port_in_12,
			port_in_13   => port_in_13,
			port_in_14   => port_in_14,
			port_in_15   => port_in_15,
			port_out_00  => port_out_00,
			port_out_01  => port_out_01,
			port_out_02  => port_out_02,
			port_out_03  => port_out_03,
			port_out_04  => port_out_04,
			port_out_05  => port_out_05,
			port_out_06  => port_out_06,
			port_out_07  => port_out_07,
			port_out_08  => port_out_08,
			port_out_09  => port_out_09,
			port_out_10  => port_out_10,
			port_out_11  => port_out_11,
			port_out_12  => port_out_12,
			port_out_13  => port_out_13,
			port_out_14  => port_out_14,
			port_out_15  => port_out_15,
			data_out     => mem_data_out
		);

	U_DECO_DATA : deco_display
		port map (
			data_in  => mem_data_out,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	U_DECO_ADDR : deco_display
		port map (
			data_in  => address,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end arch_modulo_principal;