library ieee;
use ieee.std_logic_1164.all;

entity visor_hexadecimal is
	port
	(
		data_in  : in  std_logic_vector(7 downto 0);
		seg_high : out std_logic_vector(6 downto 0); -- Dígito alto (bits 7..4)
		seg_low  : out std_logic_vector(6 downto 0)  -- Dígito bajo (bits 3..0)
	);
end visor_hexadecimal;

architecture arch_visor_hexadecimal of visor_hexadecimal is

	-- Orden de segmentos: (6 downto 0) => (g, f, e, d, c, b, a)
	-- Display de ánodo común: '0' = segmento encendido
	function nibble_to_7seg (nibble : std_logic_vector(3 downto 0)) return std_logic_vector is
		variable seg : std_logic_vector(6 downto 0);
	begin
		case nibble is
			when "0000" => seg := "1000000"; -- 0
			when "0001" => seg := "1111001"; -- 1
			when "0010" => seg := "0100100"; -- 2
			when "0011" => seg := "0110000"; -- 3
			when "0100" => seg := "0011001"; -- 4
			when "0101" => seg := "0010010"; -- 5
			when "0110" => seg := "0000010"; -- 6
			when "0111" => seg := "1111000"; -- 7
			when "1000" => seg := "0000000"; -- 8
			when "1001" => seg := "0010000"; -- 9
			when "1010" => seg := "0001000"; -- A
			when "1011" => seg := "0000011"; -- b
			when "1100" => seg := "1000110"; -- C
			when "1101" => seg := "0100001"; -- d
			when "1110" => seg := "0000110"; -- E
			when "1111" => seg := "0001110"; -- F
			when others => seg := "1111111"; -- apagado
		end case;
		return seg;
	end function nibble_to_7seg;

begin

	-- Se parte el byte en dos nibbles y cada uno va a un display
	seg_high <= nibble_to_7seg(data_in(7 downto 4));
	seg_low  <= nibble_to_7seg(data_in(3 downto 0));

end arch_visor_hexadecimal;