library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entidade: Define as entradas e saídas do circuito
entity full_adder is
    Port ( A    : in  STD_LOGIC;
           B    : in  STD_LOGIC;
           Cin  : in  STD_LOGIC;
           S    : out STD_LOGIC;
           Cout : out STD_LOGIC);
end full_adder;

-- Arquitetura: Define o comportamento lógico
architecture Behavioral of full_adder is
begin
    -- Soma: A XOR B XOR Cin
    S <= A xor B xor Cin;
    
    -- Carry Out: (A AND B) OR (Cin AND (A XOR B))
    Cout <= (A and B) or (Cin and (A xor B));
end Behavioral;
