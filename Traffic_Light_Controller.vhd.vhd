-- Code your design here
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Traffic_Light_Controller is
    Port (
        Clk      : in  STD_LOGIC;                    -- System Clock
        Reset    : in  STD_LOGIC;                    -- Asynchronous Active-High Reset
        NS_Light : out STD_LOGIC_VECTOR(2 downto 0); -- [2]=Red, [1]=Yellow, [0]=Green
        EW_Light : out STD_LOGIC_VECTOR(2 downto 0)  -- [2]=Red, [1]=Yellow, [0]=Green
    );
end Traffic_Light_Controller;

architecture Behavioral of Traffic_Light_Controller is
    -- Define the 4 states of the Moore FSM
    type state_type is (S0_NS_GREEN, S1_NS_YELLOW, S2_EW_GREEN, S3_EW_YELLOW);
    signal current_state, next_state : state_type;

    -- Counter to control duration of each light phase
    signal timer_count : integer range 0 to 10 := 0;

begin

    -- PROCESS 1: Sequential State Register & Timer Logic
    process(Clk, Reset)
    begin
        if Reset = '1' then
            current_state <= S0_NS_GREEN;
            timer_count   <= 0;
        elsif rising_edge(Clk) then
            case current_state is
                when S0_NS_GREEN =>
                    if timer_count = 4 then -- 5 clock cycles total (0 to 4)
                        current_state <= next_state;
                        timer_count   <= 0;
                    else
                        timer_count <= timer_count + 1;
                    end if;

                when S1_NS_YELLOW =>
                    if timer_count = 1 then -- 2 clock cycles total (0 to 1)
                        current_state <= next_state;
                        timer_count   <= 0;
                    else
                        timer_count <= timer_count + 1;
                    end if;

                when S2_EW_GREEN =>
                    if timer_count = 4 then -- 5 clock cycles total (0 to 4)
                        current_state <= next_state;
                        timer_count   <= 0;
                    else
                        timer_count <= timer_count + 1;
                    end if;

                when S3_EW_YELLOW =>
                    if timer_count = 1 then -- 2 clock cycles total (0 to 1)
                        current_state <= next_state;
                        timer_count   <= 0;
                    else
                        timer_count <= timer_count + 1;
                    end if;
            end case;
        end if;
    end process;

    -- PROCESS 2: Combinational Next-State & Moore Output Logic
    process(current_state)
    begin
        case current_state is
            when S0_NS_GREEN =>
                NS_Light   <= "001"; -- Green ON
                EW_Light   <= "100"; -- Red ON
                next_state <= S1_NS_YELLOW;

            when S1_NS_YELLOW =>
                NS_Light   <= "010"; -- Yellow ON
                EW_Light   <= "100"; -- Red ON
                next_state <= S2_EW_GREEN;

            when S2_EW_GREEN =>
                NS_Light   <= "100"; -- Red ON
                EW_Light   <= "001"; -- Green ON
                next_state <= S3_EW_YELLOW;

            when S3_EW_YELLOW =>
                NS_Light   <= "100"; -- Red ON
                EW_Light   <= "010"; -- Yellow ON
                next_state <= S0_NS_GREEN;
        end case;
    end process;

end Behavioral;