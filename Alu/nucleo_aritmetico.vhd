library ieee;
use ieee.numeric_std.all;
use ieee.std_logic_1164.all;

entity nucleo_aritmetico is
	port
	(
		A       : in  std_logic_vector(7 downto 0);
		B       : in  std_logic_vector(7 downto 0);
		ALU_Sel : in  std_logic_vector(2 downto 0);
		Result  : out std_logic_vector(7 downto 0);
		NZVC    : out std_logic_vector(3 downto 0)
	);
end nucleo_aritmetico;

architecture arch_nucleo_aritmetico of nucleo_aritmetico is
begin

	OPERACION : process (A, B, ALU_Sel)
		variable resta : unsigned(8 downto 0);
		variable suma  : unsigned(8 downto 0);
	begin
		if (ALU_Sel = "001") then -- operacion: A - B
			resta  := unsigned('0' & A) - unsigned('0' & B);
			Result <= std_logic_vector(resta(7 downto 0));

			-- C: prestamo, vale 1 cuando A es menor que B
			NZVC(0) <= resta(8);

			-- V: desborda si A y B tienen signos opuestos y el resultado no conserva el signo de A
			if ((A(7) = '0' and B(7) = '1' and resta(7) = '1') or
				(A(7) = '1' and B(7) = '0' and resta(7) = '0')) then
				NZVC(1) <= '1';
			else
				NZVC(1) <= '0';
			end if;

			-- Z: los 8 bits del resultado son cero
			if (resta(7 downto 0) = x"00") then
				NZVC(2) <= '1';
			else
				NZVC(2) <= '0';
			end if;

			-- N: copia del bit de signo
			NZVC(3) <= resta(7);

		elsif (ALU_Sel = "000") then -- operacion: A + B
			suma   := unsigned('0' & A) + unsigned('0' & B);
			Result <= std_logic_vector(suma(7 downto 0));

			-- C: acarreo que sale del bit 7
			NZVC(0) <= suma(8);

			-- V: desborda si A y B tienen el mismo signo y el resultado cambia de signo
			if ((A(7) = '0' and B(7) = '0' and suma(7) = '1') or
				(A(7) = '1' and B(7) = '1' and suma(7) = '0')) then
				NZVC(1) <= '1';
			else
				NZVC(1) <= '0';
			end if;

			-- Z: los 8 bits del resultado son cero
			if (suma(7 downto 0) = x"00") then
				NZVC(2) <= '1';
			else
				NZVC(2) <= '0';
			end if;

			-- N: copia del bit de signo
			NZVC(3) <= suma(7);

		else -- codigo sin operacion asignada
			Result <= x"00";
			NZVC   <= "0000";
		end if;
	end process;

end arch_nucleo_aritmetico;