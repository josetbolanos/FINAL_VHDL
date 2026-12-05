library ieee;
use ieee.std_logic_1164.all;

entity calculadora_principal is
	port
	(
		A       : in  std_logic_vector(7 downto 0); -- SW0 a SW7 (SW0 = bit menos significativo)
		B       : in  std_logic_vector(7 downto 0); -- Dipswitch externo (8 bits)
		ALU_Sel : in  std_logic_vector(2 downto 0); -- SW8 (abajo suma / arriba resta), SW9 (reset arriba) y GND
		LEDG    : out std_logic_vector(3 downto 0); -- LEDG0 cero, LEDG1 negativo, LEDG2 mayor a 255, LEDG3 entre 1 y 255
		HEX3    : out std_logic_vector(6 downto 0); -- Resultado (dígito alto)
		HEX2    : out std_logic_vector(6 downto 0); -- Resultado (dígito bajo)
		HEX1    : out std_logic_vector(6 downto 0); -- Numero A o B (dígito alto)
		HEX0    : out std_logic_vector(6 downto 0)  -- Numero A o B (dígito bajo)
	);
end calculadora_principal;

architecture arch_calculadora_principal of calculadora_principal is

	component nucleo_aritmetico is
		port
		(
			A       : in  std_logic_vector(7 downto 0);
			B       : in  std_logic_vector(7 downto 0);
			ALU_Sel : in  std_logic_vector(2 downto 0);
			NZVC    : out std_logic_vector(3 downto 0);
			Result  : out std_logic_vector(7 downto 0)
		);
	end component;

	component visor_hexadecimal is
		port
		(
			data_in  : in  std_logic_vector(7 downto 0);
			seg_high : out std_logic_vector(6 downto 0);
			seg_low  : out std_logic_vector(6 downto 0)
		);
	end component;

	signal alu_res_sig : std_logic_vector(7 downto 0); -- resultado de la ALU
	signal alu_flags   : std_logic_vector(3 downto 0); -- banderas de la ALU
	signal disp_a      : std_logic_vector(7 downto 0); -- lo que va a HEX1-HEX0
	signal disp_res    : std_logic_vector(7 downto 0); -- lo que va a HEX3-HEX2
	signal sel_alu     : std_logic_vector(2 downto 0); -- codigo que recibe la ALU
	signal es_cero     : std_logic; -- resultado = 0
	signal es_negativo : std_logic; -- resta con A < B
	signal es_mayor    : std_logic; -- suma que pasa de 255
	signal es_positivo : std_logic; -- resultado entre 1 y 255

begin

	-- La ALU solo recibe SW8: "000" = suma, "001" = resta.
	-- Asi no depende del cable a GND ni del reset (SW9).
	sel_alu <= "00" & ALU_Sel(0);

	U_ALU : nucleo_aritmetico
		port map (
			A       => A,
			B       => B,
			ALU_Sel => sel_alu,
			NZVC    => alu_flags,
			Result  => alu_res_sig
		);

	-- Condiciones para los LEDs (alu_flags: 3 = N, 2 = Z, 1 = V, 0 = C)
	es_cero     <= alu_flags(2) and not alu_flags(0);   -- 8 bits en cero y sin acarreo/prestamo
	es_negativo <= ALU_Sel(0) and alu_flags(0);         -- resta con prestamo: A < B
	es_mayor    <= (not ALU_Sel(0)) and alu_flags(0);   -- suma con acarreo: A + B > 255
	es_positivo <= not (es_cero or es_negativo or es_mayor);

	-- Reset con SW9 arriba: todo en 00. Abajo: funcionamiento normal.
	CONTROL : process (A, B, ALU_Sel, alu_res_sig, es_cero, es_negativo, es_mayor, es_positivo)
	begin
		if (ALU_Sel(1) = '1') then
			disp_a   <= x"00";
			disp_res <= x"00";
			LEDG     <= "0000";
		else
			-- Derecha: numero de la FPGA (A) mientras el dipswitch este en 0;
			--          apenas se pone un numero en el dipswitch, muestra B
			if (B = x"00") then
				disp_a <= A;
			else
				disp_a <= B;
			end if;
			disp_res <= alu_res_sig; -- izquierda: siempre el resultado A + B o A - B
			LEDG(0)  <= es_cero;     -- resultado igual a 0
			LEDG(1)  <= es_negativo; -- resultado negativo
			LEDG(2)  <= es_mayor;    -- resultado mayor a 255
			LEDG(3)  <= es_positivo; -- resultado entre 1 y 255
		end if;
	end process CONTROL;

	-- Resultado -> HEX3 y HEX2 (izquierda)
	U_DECO_ALU : visor_hexadecimal
		port map (
			data_in  => disp_res,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	-- Numero A o B -> HEX1 y HEX0 (derecha)
	U_DECO_A : visor_hexadecimal
		port map (
			data_in  => disp_a,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end arch_calculadora_principal;