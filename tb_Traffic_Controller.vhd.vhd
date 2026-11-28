-- Code your testbench here
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Traffic_Controller is
end tb_Traffic_Controller;

architecture Sim of tb_Traffic_Controller is
    component Traffic_Light_Controller
        Port (
            Clk      : in  STD_LOGIC;
            Reset    : in  STD_LOGIC;
            NS_Light : out STD_LOGIC_VECTOR(2 downto 0);
            EW_Light : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    signal Clk_tb      : STD_LOGIC := '0';
    signal Reset_tb    : STD_LOGIC := '0';
    signal NS_Light_tb : STD_LOGIC_VECTOR(2 downto 0);
    signal EW_Light_tb : STD_LOGIC_VECTOR(2 downto 0);

    constant clk_period : time := 10 ns;
    signal sim_done     : boolean := false;

begin
    -- Instantiate Unit Under Test
    UUT: Traffic_Light_Controller port map (
        Clk      => Clk_tb,
        Reset    => Reset_tb,
        NS_Light => NS_Light_tb,
        EW_Light => EW_Light_tb
    );

    -- Clock generator process (stops automatically when sim_done = true)
    clk_process: process
    begin
        while not sim_done loop
            Clk_tb <= '0';
            wait for clk_period / 2;
            Clk_tb <= '1';
            wait for clk_period / 2;
        end loop;
        wait;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- Apply initial Reset for 20 ns
        Reset_tb <= '1';
        wait for 20 ns;
        Reset_tb <= '0';

        -- Run for 28 clock cycles (2 full 14-cycle traffic loops = 280 ns)
        wait for 280 ns;

        -- Test mid-operation asynchronous Reset
        Reset_tb <= '1';
        wait for 20 ns;
        Reset_tb <= '0';
        wait for 40 ns;

        sim_done <= true; -- Halt clock cleanly
        wait;
    end process;
end Sim;
