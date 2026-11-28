-- Code your design here
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Entity: Defines the external pins (black box) of the 4-bit ALU
entity ALU_4bit is
    Port (
        A         : in  STD_LOGIC_VECTOR(3 downto 0); -- 4-bit Input Operand A
        B         : in  STD_LOGIC_VECTOR(3 downto 0); -- 4-bit Input Operand B
        Sel       : in  STD_LOGIC_VECTOR(2 downto 0); -- 3-bit Opcode Selector
        Result    : out STD_LOGIC_VECTOR(3 downto 0); -- 4-bit Output Result
        Carry_Out : out STD_LOGIC                     -- 1-bit Carry/Borrow Flag
    );
end ALU_4bit;

-- Architecture: Behavioral model using a combinational process
architecture Behavioral of ALU_4bit is
begin
    -- Sensitivity list includes all inputs so output updates immediately
    process(A, B, Sel)
        -- 5-bit temporary variable to capture carry/borrow in MSB (bit 4)
        variable temp : unsigned(4 downto 0);
    begin
        -- Default initialization to prevent unintended latches
        temp := (others => '0');

        case Sel is
            -- Arithmetic Operations (using 5-bit unsigned math)
            when "000" => -- Addition: A + B
                temp := ('0' & unsigned(A)) + ('0' & unsigned(B));
            
            when "001" => -- Subtraction: A - B
                temp := ('0' & unsigned(A)) - ('0' & unsigned(B));
            
            when "010" => -- Increment A: A + 1
                temp := ('0' & unsigned(A)) + 1;
            
            when "011" => -- Decrement A: A - 1
                temp := ('0' & unsigned(A)) - 1;

            -- Bitwise Logic Operations (MSB remains '0')
            when "100" => -- Bitwise AND
                temp := '0' & unsigned(A and B);
            
            when "101" => -- Bitwise OR
                temp := '0' & unsigned(A or B);
            
            when "110" => -- Bitwise XOR
                temp := '0' & unsigned(A xor B);
            
            when "111" => -- Bitwise NOT (Inverts A)
                temp := '0' & unsigned(not A);
            
            when others =>
                temp := (others => '0');
        end case;

        -- Assign lower 4 bits to Result and MSB (bit 4) to Carry_Out
        Result    <= std_logic_vector(temp(3 downto 0));
        Carry_Out <= temp(4);
    end process;
end Behavioral;