library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Routing_Unit is
		Port(
		-- clk, reset: in std_logic;
		router_num: in unsigned(4 downto 0); 
		port0_dst, port1_dst, port2_dst, port3_dst, port4_dst: in STD_LOGIC_VECTOR(11 downto 0); --flit from ports
		arbiter_north, arbiter_east, arbiter_south, arbiter_west, arbiter_local: out STD_LOGIC_VECTOR(4 downto 0) --request to related arbiter
		-- arbiter_north_reg, arbiter_east_reg, arbiter_south_reg, arbiter_west_reg, arbiter_local_reg: out STD_LOGIC_VECTOR(4 downto 0); --request to related arbiter

		--خبر گرفتن از آربیترها
		-- grant_north, grant_east, grant_south, grant_west, grant_local: in STD_LOGIC_VECTOR(4 downto 0) --from arbiters
		);
end Routing_Unit;

architecture behavior of Routing_Unit is


		signal src_addr: unsigned(4 downto 0);
		--signal dst_c_0,dst_c_1,dst_c_2,dst_c_3,dst_r_0,dst_r_1,dst_r_2,dst_r_3: integer:=0;
		-- signal arbiter_north_next, arbiter_east_next, arbiter_south_next, arbiter_west_next, arbiter_local_next: STD_LOGIC_VECTOR(4 downto 0):= (others => '0');
		-- signal arbiter_north, arbiter_east, arbiter_south, arbiter_west, arbiter_local: STD_LOGIC_VECTOR(4 downto 0):= (others => '0');
		signal src_router_column, src_router_row: integer:=0;
		-- signal request_0_cnt, request_1_cnt,request_2_cnt,request_3_cnt,request_4_cnt: integer:=0;
		-- signal request_0, request_1,request_2,request_3,request_4: std_logic:= '0';
		
	begin
		 -- process(clk, reset)
		-- begin
        -- if reset = '1' then
            -- arbiter_north_reg <= (others => '0');
            -- arbiter_east_reg  <= (others => '0');
            -- arbiter_south_reg <= (others => '0');
            -- arbiter_west_reg  <= (others => '0');
            -- arbiter_local_reg <= (others => '0');
        -- elsif rising_edge(clk) then
            -- arbiter_north_reg <= arbiter_north_next;
            -- arbiter_east_reg  <= arbiter_east_next;
            -- arbiter_south_reg <= arbiter_south_next;
            -- arbiter_west_reg  <= arbiter_west_next;
            -- arbiter_local_reg <= arbiter_local_next;
		-- end if;
	-- end process;
		
	
			 src_router_column <= to_integer(router_num) mod 4;
			 src_router_row <= to_integer(router_num) / 4;
			 	
	
	--Port 4
		process(port4_dst) --for compute column and row for each input
	variable dst_c_4, dst_r_4: integer:=0;		
	begin
		if port4_dst = "000000000000" then
        arbiter_north(4) <= '0';
        arbiter_east(4) <= '0';
        arbiter_south(4) <= '0';
        arbiter_west(4) <= '0';
        arbiter_local(4) <= '0'; 
		elsif port4_dst(11 downto 10) = "00" or port4_dst(11 downto 10) = "10" then
				
			if port4_dst(11 downto 10) = "10" then
					arbiter_north(4) <= '0';
					arbiter_east(4) <= '0' ;
					arbiter_south(4) <= '0';
					arbiter_west(4) <= '0' ;
					arbiter_local(4) <= '0';
			else		
		--destination
			dst_c_4 := to_integer(unsigned(port4_dst(4 downto 0))) mod 4;
			dst_r_4 := to_integer(unsigned(port4_dst(4 downto 0))) / 4;	
			
				if  src_router_column < dst_c_4 then
				arbiter_east(4) <= '1';
				elsif src_router_column > dst_c_4 then
				arbiter_west(4) <= '1';
				elsif src_router_row < dst_r_4 then 
				arbiter_south(4) <= '1';
				elsif src_router_row > dst_r_4 then
				arbiter_north(4) <= '1';
				else 
				arbiter_local(4) <= '1';
				end if;
			end if;
		else 				--port4_dst(11 downto 10) = "10" then
			arbiter_local(4) <= '1'; --packet has reached destination
		end if;
	end process;
	
--Port 3
		process(port3_dst) --for compute column and row for each input
	variable dst_c_3, dst_r_3: integer:=0;		
	begin
		if port3_dst = "000000000000" then
        arbiter_north(3) <= '0';
        arbiter_east(3) <= '0';
        arbiter_south(3) <= '0';
        arbiter_west(3) <= '0';
        arbiter_local(3) <= '0'; 
		elsif port3_dst(11 downto 10) = "00" or port3_dst(11 downto 10) = "10" then
				
			if port3_dst(11 downto 10) = "10" then
					arbiter_north(3) <= '0';
					arbiter_east(3) <= '0' ;
					arbiter_south(3) <= '0';
					arbiter_west(3) <= '0' ;
					arbiter_local(3) <= '0';
			else		
		--destination
			dst_c_3 := to_integer(unsigned(port3_dst(4 downto 0))) mod 4;
			dst_r_3 := to_integer(unsigned(port3_dst(4 downto 0))) / 4;	
			
				if  src_router_column < dst_c_3 then
				arbiter_east(3) <= '1';
				elsif src_router_column > dst_c_3 then
				arbiter_west(3) <= '1';
				elsif src_router_row < dst_r_3 then 
				arbiter_south(3) <= '1';
				elsif src_router_row > dst_r_3 then
				arbiter_north(3) <= '1';
				else 
				arbiter_local(3) <= '1';
				end if;
			end if;
		else 				--port4_dst(11 downto 10) = "10" then
			arbiter_local(3) <= '1'; --packet has reached destination
		end if;
	end process;	

--Port 2
		process(port2_dst) --for compute column and row for each input
	variable dst_c_2, dst_r_2: integer:=0;		
	begin
		if port2_dst = "000000000000" then
        arbiter_north(2) <= '0';
        arbiter_east(2) <= '0';
        arbiter_south(2) <= '0';
        arbiter_west(2) <= '0';
        arbiter_local(2) <= '0'; 
		elsif port2_dst(11 downto 10) = "00" or port2_dst(11 downto 10) = "10" then
				
			if port2_dst(11 downto 10) = "10" then
					arbiter_north(2) <= '0';
					arbiter_east(2) <= '0' ;
					arbiter_south(2) <= '0';
					arbiter_west(2) <= '0' ;
					arbiter_local(2) <= '0';
			else		
		--destination
			dst_c_2 := to_integer(unsigned(port2_dst(4 downto 0))) mod 4;
			dst_r_2 := to_integer(unsigned(port2_dst(4 downto 0))) / 4;	
			
				if  src_router_column < dst_c_2 then
				arbiter_east(2) <= '1';
				elsif src_router_column > dst_c_2 then
				arbiter_west(2) <= '1';
				elsif src_router_row < dst_r_2 then 
				arbiter_south(2) <= '1';
				elsif src_router_row > dst_r_2 then
				arbiter_north(2) <= '1';
				else 
				arbiter_local(2) <= '1';
				end if;
			end if;
		else 				--port4_dst(11 downto 10) = "10" then
			arbiter_local(2) <= '1'; --packet has reached destination
		end if;
	end process;

--Port 1
		process(port1_dst) --for compute column and row for each input
	variable dst_c_1, dst_r_1: integer:=0;		
	begin
		if port1_dst = "000000000000" then
        arbiter_north(1) <= '0';
        arbiter_east(1) <= '0';
        arbiter_south(1) <= '0';
        arbiter_west(1) <= '0';
        arbiter_local(1) <= '0'; 
		elsif port1_dst(11 downto 10) = "00" or port1_dst(11 downto 10) = "10" then
				
			if port1_dst(11 downto 10) = "10" then
					arbiter_north(1) <= '0';
					arbiter_east(1) <= '0' ;
					arbiter_south(1) <= '0';
					arbiter_west(1) <= '0' ;
					arbiter_local(1) <= '0';
			else		
		--destination
			dst_c_1 := to_integer(unsigned(port1_dst(4 downto 0))) mod 4;
			dst_r_1 := to_integer(unsigned(port1_dst(4 downto 0))) / 4;	
			
				if  src_router_column < dst_c_1 then
				arbiter_east(1) <= '1';
				elsif src_router_column > dst_c_1 then
				arbiter_west(1) <= '1';
				elsif src_router_row < dst_r_1 then 
				arbiter_south(1) <= '1';
				elsif src_router_row > dst_r_1 then
				arbiter_north(1) <= '1';
				else 
				arbiter_local(1) <= '1';
				end if;
			end if;
		else 				--port4_dst(11 downto 10) = "10" then
			arbiter_local(1) <= '1'; --packet has reached destination
		end if;
	end process;

--Port 0
		process(port0_dst) --for compute column and row for each input
	variable dst_c_0, dst_r_0: integer:=0;		
	begin
		if port0_dst = "000000000000" then
        arbiter_north(0) <= '0';
        arbiter_east(0) <= '0';
        arbiter_south(0) <= '0';
        arbiter_west(0) <= '0';
        arbiter_local(0) <= '0'; 
		elsif port0_dst(11 downto 10) = "00" or port0_dst(11 downto 10) = "10" then
				
			if port0_dst(11 downto 10) = "10" then
					arbiter_north(0) <= '0';
					arbiter_east(0) <= '0' ;
					arbiter_south(0) <= '0';
					arbiter_west(0) <= '0' ;
					arbiter_local(0) <= '0';
			else		
		--destination
			dst_c_0 := to_integer(unsigned(port0_dst(4 downto 0))) mod 4;
			dst_r_0 := to_integer(unsigned(port0_dst(4 downto 0))) / 4;	
			
				if  src_router_column < dst_c_0 then
				arbiter_east(0) <= '1';
				elsif src_router_column > dst_c_0 then
				arbiter_west(0) <= '1';
				elsif src_router_row < dst_r_0 then 
				arbiter_south(0) <= '1';
				elsif src_router_row > dst_r_0 then
				arbiter_north(0) <= '1';
				else 
				arbiter_local(0) <= '1';
				end if;
			end if;
		else 				--port4_dst(11 downto 10) = "10" then
			arbiter_local(0) <= '1'; --packet has reached destination
		end if;
	end process;	
end behavior;