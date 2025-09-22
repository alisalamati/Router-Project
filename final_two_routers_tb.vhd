library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_STD.all;

entity final_two_routers_tb is
end entity;

architecture sim of final_two_routers_tb is
    component final_two_routers
		port(
			clk, reset: in STD_LOGIC;

			--input ports
			from_router_1,from_router_9,from_router_4,from_local_5: in STD_LOGIC_VECTOR(11 downto 0);
			from_router_2,from_router_7,from_router_10,from_local_6:in STD_LOGIC_VECTOR(11 downto 0);
			wr_from_1, wr_from_6, wr_from_9, wr_from_4, wr_from_L5, wr_from_2, wr_from_7, wr_from_10, wr_from_5, wr_from_L6: in STD_LOGIC;

			--output ports
			to_router_1,to_router_9,to_router_4,to_local_5: out STD_LOGIC_VECTOR(11 downto 0);
			to_router_2,to_router_7,to_router_10,to_local_6:out STD_LOGIC_VECTOR(11 downto 0)
			);
    end component;

    signal clk, reset: STD_LOGIC := '0';
    signal from_router_1, from_router_9, from_router_4, from_local_5: STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
    signal from_router_2, from_router_7, from_router_10, from_local_6: STD_LOGIC_VECTOR(11 downto 0) := (others => '0');
    signal to_router_1, to_router_9, to_router_4, to_local_5: STD_LOGIC_VECTOR(11 downto 0);
    signal to_router_2, to_router_7, to_router_10, to_local_6: STD_LOGIC_VECTOR(11 downto 0);
	signal wr_from_1, wr_from_6, wr_from_9, wr_from_4, wr_from_L5, wr_from_2, wr_from_7, wr_from_10, wr_from_5, wr_from_L6: STD_LOGIC := '0';

   constant CLK_PERIOD: time := 100 ns;

begin
    UUT: final_two_routers
        port map(
            clk => clk,
            reset => reset,
            from_router_1 => from_router_1,
            from_router_7 => from_router_7,
            from_router_10 => from_router_10,
            from_router_9 => from_router_9,
            from_local_6 => from_local_6,
            from_router_2 => from_router_2,
            from_router_4 => from_router_4,
            from_local_5 => from_local_5,
            to_router_9 => to_router_9,
            to_router_4 => to_router_4,
            to_router_1 => to_router_1,
            to_router_2 => to_router_2,
            to_router_7 => to_router_7,
            to_router_10 => to_router_10,
            to_local_5 => to_local_5,
            to_local_6 => to_local_6,
			wr_from_1 => wr_from_1,
			wr_from_6 => wr_from_6, --between 5 and 6
			wr_from_9 => wr_from_9,
			wr_from_4 => wr_from_4,
			wr_from_L5 => wr_from_L5,
			wr_from_2  => wr_from_2,
			wr_from_7  => wr_from_7, 
			wr_from_10 => wr_from_10,
			wr_from_5  => wr_from_5,--between 5 and 6
			wr_from_L6 => wr_from_L6
        );

    -- Clock process
    clk_process: process
    begin
       
        while true loop
            clk <= '0';
            wait for CLK_PERIOD/2;
            clk <= '1';
            wait for CLK_PERIOD/2;
        end loop;
    end process;

    -- Test process
    test_process: process
    begin
        from_router_1 <= (others => '0');
		from_router_2 <= (others => '0');
		from_router_4 <= (others => '0');
		from_local_5  <= (others => '0');
		from_local_6  <= (others => '0');
		from_router_7 <= (others => '0');
		from_router_9 <= (others => '0');
		from_router_10<= (others => '0');
		wr_from_1 <= '0';
		wr_from_6 <= '0'; --between 5 and 6
		wr_from_9 <= '0';
		wr_from_4 <= '0';
		wr_from_L5 <= '0';
		wr_from_2 <= '0';
		wr_from_7  <= '0'; 
		wr_from_10  <= '0';
		wr_from_5   <= '0';--between 5 and 6
		wr_from_L6  <= '0';
		--reset for Test 1
		reset <= '1';
        wait for CLK_PERIOD; 
        reset <= '0';
        wait for CLK_PERIOD; 
		

        -- Test Case 1 --> 80%
        from_router_1 <= "00" & "00000" & "01001"; -- Destination: Router 9 --header
        from_router_7 <= "00" & "00000" & "00100"; -- Destination: Router 4 --header
        from_router_10 <= "00" & "00000" & "00001"; -- Destination: Router 1 --header
        from_router_9 <= "00" & "00000" & "00010"; -- Destination: Router 2 --header
		wr_from_1 <= '1';
		wr_from_7 <= '1';
		wr_from_10 <= '1';
		wr_from_9 <= '1';
		wait for CLK_PERIOD; 
        from_router_1 <= "10" & "00000" & "01001"; -- Destination: Router 9 --tail
        from_router_7 <= "10" & "00000" & "00100"; -- Destination: Router 4 --tail
        from_router_10 <= "10" & "00000" & "00001"; -- Destination: Router 1 --tail
        from_router_9 <= "10" & "00000" & "00010"; -- Destination: Router 2 --tail
		wait for CLK_PERIOD;
		wr_from_1 <= '0';
		wr_from_7 <= '0';
		wr_from_10 <= '0';
		wr_from_9 <= '0';
		wait for CLK_PERIOD;
		
		
		--Test Case 2 --> 20%
		from_local_6 <= "00" & "00000" & "00001"; -- Destination: Router 1 --header
		from_router_10 <= "00" & "00000" & "01001"; -- Destination: Router 9 --header
		from_router_2 <= "00" & "00000" & "01001"; -- Destination: Router 9 --header
		wr_from_L6 <= '1';
		wr_from_10 <= '1';
		wr_from_2 <= '1';
		wait for CLK_PERIOD;
		from_local_6 <= "10" & "00000" & "00001"; -- Destination: Router 1 --tail
		from_router_10 <= "10" & "00000" & "01001"; -- Destination: Router 9 --tail
		from_router_2 <= "10" & "00000" & "01001"; -- Destination: Router 9 --tail
		wait for CLK_PERIOD;
		wr_from_L6 <= '0';
		wr_from_10 <= '0';
		wr_from_2 <= '0';
		
		wait for CLK_PERIOD;
			
		
		wait;
    end process;
end sim;