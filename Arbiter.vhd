library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Arbiter is

    port (
        clk, reset : 		in  STD_LOGIC;
        request_in : 		in  STD_LOGIC_VECTOR (4 downto 0);  -- arbiter_north, arbiter_east, arbiter_south, arbiter_west, arbiter_local
        credit_in_arb : 	in STD_LOGIC;  -- signal full from buffers, tu file koli mn 5 ta nemune migiram ke har credit ro be ye buffer vasl mikonm
        write_request_arb : out STD_LOGIC;  --har vaght grant dadam be port maghsade motasel be arbiter ham ye wr midam
        grant:  out STD_LOGIC_VECTOR(4 downto 0);   -- ba har bit moshakhas mikonm ke kodum port rd dare
		select_mux: out STD_LOGIC_VECTOR(2 downto 0)
    );
end Arbiter;

architecture Behavioral of Arbiter is
	type my_type is (waitr4,waitr3,waitr2,waitr1,waitr0,grant4,grant3,grant2,grant1,grant0);
	signal state_reg, state_next: my_type;
	
begin

	---------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            state_reg <= waitr4; --by default
            -- grant <= "00000"; --new
            -- select_mux <= "000"; --new
            -- write_request_arb <= '0'; --new
        elsif rising_edge(clk) then
            state_reg <= state_next;
		end if;
	end process;
	
		
	
	process(state_reg, request_in, credit_in_arb)
		begin
			-- default value
    			grant <= "00000";
    			select_mux <= "000";
				write_request_arb <= '0';
				state_next <= state_reg; -- state_next

		if credit_in_arb = '0' then --when is 1 that mean the destination buffer had full
			

			 case state_reg is
				when waitr4 =>
					if request_in(4) ='1' then
						state_next <= grant4;
					elsif request_in(3) ='1' then
						state_next <= grant3;
					elsif request_in(2) ='1' then
						state_next <= grant2;
					elsif request_in(1) ='1' then
						state_next <= grant1;
					elsif request_in(0) ='1' then
						state_next <= grant0;
					else
						state_next <= waitr4;
					end if;
				when waitr3 =>
					if request_in(3) ='1' then
						state_next <= grant3;
					elsif request_in(4) ='1' then
						state_next <= grant4;
					elsif request_in(2) ='1' then
						state_next <= grant2;
					elsif request_in(1) ='1' then
						state_next <= grant1;
					elsif request_in(0) ='1' then
						state_next <= grant0;
					else
						state_next <= waitr3;
					end if;
					when waitr2 =>
					if request_in(2) ='1' then
						state_next <= grant2;
					elsif request_in(4) ='1' then
						state_next <= grant4;
					elsif request_in(3) ='1' then
						state_next <= grant3;
					elsif request_in(1) ='1' then
						state_next <= grant1;
					elsif request_in(0) ='1' then
						state_next <= grant0;
					else
						state_next <= waitr2;
					end if;
					when waitr1 =>
					if request_in(1) ='1' then
						state_next <= grant1;
					elsif request_in(4) ='1' then
						state_next <= grant4;
					elsif request_in(3) ='1' then
						state_next <= grant3;
					elsif request_in(2) ='1' then
						state_next <= grant2;
					elsif request_in(0) ='1' then
						state_next <= grant0;
					else
						state_next <= waitr1;
					end if;
					when waitr0 =>
					if request_in(0) ='1' then
						state_next <= grant0;
					elsif request_in(4) ='1' then
						state_next <= grant4;
					elsif request_in(3) ='1' then
						state_next <= grant3;
					elsif request_in(2) ='1' then
						state_next <= grant2;
					elsif request_in(1) ='1' then
						state_next <= grant1;
					else
						state_next <= waitr0;
					end if;
					--grant
					when grant4 =>
					if request_in(4) ='1' then
						state_next <= grant4;
					else
						state_next <= waitr3;
					end if;
					grant(4) <= '1';
					select_mux <= "101";
					write_request_arb <= '1'; --any way when the destination buffer is not full we have write
					----------------
					when grant3 =>
					if request_in(3) ='1' then
						state_next <= grant3;
					else
						state_next <= waitr2;
					end if;
					grant(3) <= '1';
					select_mux <= "100";
					write_request_arb <= '1';
					--------------
					when grant2 =>
					if request_in(2) ='1' then
						state_next <= grant2;
					else
						state_next <= waitr1;
					end if;
					grant(2) <= '1';
					select_mux <= "011";
					write_request_arb <= '1';
					 --------
					when grant1 =>
					if request_in(1) ='1' then
						state_next <= grant1;
					else
						state_next <= waitr0;
					end if;
					grant(1) <= '1';
					select_mux <= "010";
					write_request_arb <= '1';
					----------
					when grant0 =>
					if request_in(0) ='1' then
						state_next <= grant0;
					else
						state_next <= waitr4;
					end if;
					grant(0) <= '1'; --read for port0
					select_mux <= "001";
					write_request_arb <= '1';
					end case;
					----------
					else
						state_next <= waitr4; --tu har stati ke budim mimunim va granti ham nemidim
					end if;
					   	--fifo buffer ha tu tarahi koli signal writeshun ro ba har kodum az in meghdar dehi mikonan 
					end process;
					end Behavioral;