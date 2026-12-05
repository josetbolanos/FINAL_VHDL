library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- RAM de 96 bytes: direcciones 80h a DFh (128 a 223)
entity ram_datos is
	port
	(
		address  : in  std_logic_vector(7 downto 0);
		data_in  : in  std_logic_vector(7 downto 0);
		writn    : in  std_logic;
		clock    : in  std_logic;
		data_out : out std_logic_vector(7 downto 0)
	);
end ram_datos;

architecture arch_ram_datos of ram_datos is

	type rw_type is array (128 to 223) of std_logic_vector(7 downto 0);
	signal RW : rw_type;
	signal EN : std_logic;

begin

	enable : process (address)
	begin
		if ((to_integer(unsigned(address)) >= 128) and
			(to_integer(unsigned(address)) <= 223)) then
			EN <= '1';
		else
			EN <= '0';
		end if;
	end process;

	memoria : process (clock)
	begin
		if (clock'event and clock = '1') then
			if (EN = '1' and writn = '1') then
				RW(to_integer(unsigned(address))) <= data_in;
			elsif (EN = '1' and writn = '0') then
				data_out <= RW(to_integer(unsigned(address)));
			end if;
		end if;
	end process;

end arch_ram_datos;