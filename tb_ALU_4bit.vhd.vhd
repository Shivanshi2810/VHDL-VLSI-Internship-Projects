-- Code your testbench here

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Testbench entity is always empty
entity tb_ALU_4bit is
end tb_ALU_4bit;

architecture Sim of tb_ALU_4bit is
    -- Component declaration matching the Design entity
    component ALU_4bit
        Port (
            A         : in  STD_LOGIC_VECTOR(3 downto 0);
            B         : in  STD_LOGIC_VECTOR(3 downto 0);
            Sel       : in  STD_LOGIC_VECTOR(2 downto 0);
            Result    : out STD_LOGIC_VECTOR(3 downto 0);
            Carry_Out : out STD_LOGIC
        );
    end component;

    -- Internal test signals
    signal A_tb         : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal B_tb         : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal Sel_tb       : STD_LOGIC_VECTOR(2 downto 0) := (others => '0');
    signal Result_tb    : STD_LOGIC_VECTOR(3 downto 0);
    signal Carry_Out_tb : STD_LOGIC;

begin
    -- Instantiate the Unit Under Test (UUT)
    UUT: ALU_4bit port map (
        A         => A_tb,
        B         => B_tb,
        Sel       => Sel_tb,
        Result    => Result_tb,
        Carry_Out => Carry_Out_tb
    );

    -- Stimulus process: feeds test vectors every 10 ns
    stim_proc: process
    begin
        -- Set A = 10 (1010), B = 6 (0110)
        A_tb <= "1010";
        B_tb <= "0110";

        Sel_tb <= "000"; wait for 10 ns; -- 10 + 6 = 16 -> Result="0000", Carry='1'
        Sel_tb <= "001"; wait for 10 ns; -- 10 - 6 = 4  -> Result="0100", Carry='0'
        Sel_tb <= "010"; wait for 10 ns; -- 10 + 1 = 11 -> Result="1011", Carry='0'
        Sel_tb <= "011"; wait for 10 ns; -- 10 - 1 = 9  -> Result="1001", Carry='0'
        Sel_tb <= "100"; wait for 10 ns; -- 1010 AND 0110 -> Result="0010", Carry='0'
        Sel_tb <= "101"; wait for 10 ns; -- 1010 OR  0110 -> Result="1110", Carry='0'
        Sel_tb <= "110"; wait for 10 ns; -- 1010 XOR 0110 -> Result="1100", Carry='0'
        Sel_tb <= "111"; wait for 10 ns; -- NOT 1010      -> Result="0101", Carry='0'

        -- Edge Case: Subtraction with Borrow (A = 4, B = 9)
        A_tb <= "0100";
        B_tb <= "1001";
        Sel_tb <= "001"; wait for 10 ns; -- 4 - 9 = -5 (1011 in 2's comp), Carry='1'

        wait; -- Stop simulation cleanly
    end process;
end Sim;