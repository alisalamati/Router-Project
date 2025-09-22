library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_STD.all;

entity Router is
	port(
		clk, reset: in STD_LOGIC;
		r_num:      in unsigned(4 downto 0); --router number will be the source in routing unit
		wr_in_0,wr_in_1,wr_in_2,wr_in_3,wr_in_4: in STD_LOGIC; --from other Routers
		wr_out_0,wr_out_1,wr_out_2,wr_out_3,wr_out_4: out STD_LOGIC; --for packet_out in other Routers
		-- input portts
		packet_in_0: in STD_LOGIC_VECTOR(11 downto 0); --must be 2 flits
		packet_in_1: in STD_LOGIC_VECTOR(11 downto 0); --must be 2 flits
		packet_in_2: in STD_LOGIC_VECTOR(11 downto 0); --must be 2 flits
		packet_in_3: in STD_LOGIC_VECTOR(11 downto 0); --must be 2 flits
		packet_in_4: in STD_LOGIC_VECTOR(11 downto 0); --must be 2 flits
		--output ports
		packet_out_0: out STD_LOGIC_VECTOR(11 downto 0); --will send the packet to adjacent Router
		packet_out_1: out STD_LOGIC_VECTOR(11 downto 0); --will send the packet to adjacent Router
		packet_out_2: out STD_LOGIC_VECTOR(11 downto 0); --will send the packet to adjacent Router
		packet_out_3: out STD_LOGIC_VECTOR(11 downto 0); --will send the packet to adjacent Router
		packet_out_4: out STD_LOGIC_VECTOR(11 downto 0) --will send the packet to adjacent Router
	);
end entity;

architecture Behavioral of Router is
	
	--FIFO Signals
	signal full_N, full_E, full_S, full_W, full_L: STD_LOGIC;
	signal read_signal: STD_LOGIC_VECTOR(4 downto 0); 
	signal data_out_N,data_out_E,data_out_S,data_out_W,data_out_L: STD_LOGIC_VECTOR(11 downto 0); 

	--Routing unit signals
	signal arbiter_north,arbiter_east,arbiter_south,arbiter_west,arbiter_local: STD_LOGIC_VECTOR(4 downto 0);

	--Arbiter Signals
	signal write_rq_to_Buffer: STD_LOGIC_VECTOR(4 downto 0); --write request be buffer
	signal read_n, read_e, read_s, read_w, read_l: STD_LOGIC_VECTOR(4 downto 0);
	signal select_mux_N,select_mux_E,select_mux_S,select_mux_W,select_mux_L: STD_LOGIC_VECTOR(2 downto 0); --send to crossbar switch mux


    component crossbar_switch 
		port (
		select_mux_N,select_mux_E,select_mux_S,select_mux_W,select_mux_L : in STD_LOGIC_VECTOR(2 downto 0); --select_mux
		
		data_input0, data_input1, data_input2, data_input3, data_input4: in STD_LOGIC_VECTOR(11 downto 0); --from buffer, north, east, ....
		data_output0, data_output1, data_output2, data_output3, data_output4: out STD_LOGIC_VECTOR(11 downto 0) --send to adjacent buffer,north
		);
		end component;

	component Arbiter
         port (
        clk, reset : 		in  STD_LOGIC;
        request_in : 		in  STD_LOGIC_VECTOR (4 downto 0);  -- arbiter_north, arbiter_east, arbiter_south, arbiter_west, arbiter_local
        credit_in_arb : 	in STD_LOGIC;  -- signal full from buffers, tu file koli mn 5 ta nemune migiram ke har credit ro be ye buffer vasl mikonm
        write_request_arb : out STD_LOGIC;  --har vaght grant dadam be port maghsade motasel be arbiter ham ye wr midam
        grant      :        out STD_LOGIC_VECTOR(4 downto 0);   -- ba har bit moshakhas mikonm ke kodum port rd dare
		select_mux: 		out STD_LOGIC_VECTOR(2 downto 0)
		);
    end component;
	
	component Routing_Unit
		Port(
        router_num: in unsigned(4 downto 0); 
        port0_dst, port1_dst, port2_dst, port3_dst, port4_dst: in STD_LOGIC_VECTOR(11 downto 0);
        arbiter_north, arbiter_east, arbiter_south, arbiter_west, arbiter_local: out STD_LOGIC_VECTOR(4 downto 0)
        -- grant_north, grant_east, grant_south, grant_west, grant_local: in STD_LOGIC_VECTOR(4 downto 0)  -- Added grant inputs
    );
	end component;
	
    component FIFO_Top
        port (
             clk, reset: in std_logic;
       	 wr_request, grant_in: in std_logic; --wr. rd,  receive write request from adjacent arbiter
        data: in std_logic_vector(11 downto 0); --wr_data,  income packet
        output_B: out std_logic_vector(11 downto 0); --rd_data output packet
        credit_out: out std_logic --full  --credit_out will be send its value to adjacent arbiter and credit_in is full signal from adjacent arbiter that arbiter will be consider
    );
    end component;

	--Port map	
	begin
	Rout_unit: Routing_Unit
		port map(
			router_num => r_num,
			port0_dst => data_out_N,
			port1_dst => data_out_E,
			port2_dst => data_out_S,
			port3_dst => data_out_W,
			port4_dst => data_out_L,
			arbiter_north => arbiter_north,
			arbiter_east => arbiter_east,
			arbiter_south => arbiter_south,
			arbiter_west => arbiter_west,
			arbiter_local => arbiter_local
			-- grant_north => read_n,  -- Added
			-- grant_east => read_e,   -- Added
			-- grant_south => read_s,  -- Added
			-- grant_west => read_w,   -- Added
			-- grant_local => read_l   -- Added
		);
			
    -- آربیتر
    ARB_north: Arbiter
        port map (
            clk => clk,
            reset => reset,
            request_in => arbiter_north,
            credit_in_arb => full_N, --full_internal(0), 
            write_request_arb => write_rq_to_Buffer(0),--crossbar switch
            grant => read_n,          -- send to crossbar mux
	    select_mux =>select_mux_N --select from Arbiter North
        );
	ARB_east: Arbiter
        port map (
            clk => clk,
            reset => reset,
            request_in => arbiter_east,
            credit_in_arb => full_E, --full_internal(1), 
            write_request_arb => write_rq_to_Buffer(1),--crossbar switch
            grant => read_e,          -- send to crossbar mux
	    select_mux =>select_mux_E --select from Arbiter North
        );	
	ARB_south: Arbiter
        port map (
            clk => clk,
            reset => reset,
            request_in => arbiter_south,
            credit_in_arb => full_S, --full_internal(2), 
            write_request_arb => write_rq_to_Buffer(2),--crossbar switch
            grant => read_s,          -- send to crossbar mux
			select_mux =>select_mux_S --select from Arbiter North
        );	
	ARB_west: Arbiter
        port map (
            clk => clk,
            reset => reset,
            request_in => arbiter_west,
            credit_in_arb => full_W, --full_internal(3), 
            write_request_arb => write_rq_to_Buffer(3),--crossbar switch
            grant => read_w,          -- send to crossbar mux
			select_mux =>select_mux_W --select from Arbiter North
        );	
	ARB_local: Arbiter
        port map (
            clk => clk,
            reset => reset,
            request_in => arbiter_local,
            credit_in_arb => full_L, --full_internal(4), 
            write_request_arb => write_rq_to_Buffer(4),--crossbar switch
            grant => read_l,          -- send to crossbar mux
	    select_mux =>select_mux_L --select from Arbiter North
        );	
		
	

	X_bar_switch: crossbar_switch
				port map(
				select_mux_N => select_mux_N,
				select_mux_E => select_mux_E,
				select_mux_S => select_mux_S,
				select_mux_W => select_mux_W,
				select_mux_L => select_mux_L,
				data_input0 => data_out_N, --output of each buffer
				data_input1 => data_out_E,
				data_input2 => data_out_S,
				data_input3 => data_out_W,
				data_input4 => data_out_L,
				data_output0 => packet_out_0, --
				data_output1 => packet_out_1,
				data_output2 => packet_out_2,
				data_output3 => packet_out_3,
				data_output4 => packet_out_4
				);

	FIFO_local: FIFO_Top
				port map(
					clk => clk,
					reset => reset,
					wr_request =>  wr_in_4,
					grant_in => read_signal(4),
					data => packet_in_4,--from test bench
					output_B=> data_out_L,--send to destination
					credit_out => full_L --full_internal(4) --full signal 
					);
	FIFO_west: FIFO_Top
				port map(
					clk => clk,
					reset => reset,
					wr_request =>  wr_in_3,
					grant_in => read_signal(3),
					data => packet_in_3,--from test bench
					output_B => data_out_W,--send to destination
					credit_out => full_W --full_internal(3) --full signal 
					);
	FIFO_south: FIFO_Top
				port map(
					clk => clk,
					reset => reset,
					wr_request => wr_in_2,
					grant_in => read_signal(2),
					data => packet_in_2,--from test bench
					output_B=> data_out_S,--send to destination
					credit_out => full_S --full_internal(2) --full signal 
					);
	FIFO_east: FIFO_Top
				port map(
					clk => clk,
					reset => reset,
					wr_request => wr_in_1,
					grant_in =>read_signal(1),
					data => packet_in_1,--from test bench
					output_B=> data_out_E,--send to destination
					credit_out => full_E--full_internal(1) --full signal 
					);
	FIFO_north: FIFO_Top
				port map(
					clk => clk,
					reset => reset,
					wr_request => wr_in_0,
					grant_in => read_signal(0),
					data => packet_in_0,--from test bench
					output_B=> data_out_N,--send to destination
					credit_out => full_N --full_internal(0) --full signal 
					);				
					
		--read signal for input buffer
		process(read_n, read_e, read_s, read_w, read_l)
			begin
		read_signal(0) <=read_n(0) or read_e(0) or read_s(0) or read_w(0) or read_l(0);
		read_signal(1) <=read_n(1) or read_e(1) or read_s(1) or read_w(1) or read_l(1);
		read_signal(2) <=read_n(2) or read_e(2) or read_s(2) or read_w(2) or read_l(2);
		read_signal(3) <=read_n(3) or read_e(3) or read_s(3) or read_w(3) or read_l(3);
		read_signal(4) <=read_n(4) or read_e(4) or read_s(4) or read_w(4) or read_l(4);
		end process;
		wr_out_0 <= write_rq_to_Buffer(0);
		wr_out_1 <= write_rq_to_Buffer(1);
		wr_out_2 <= write_rq_to_Buffer(2);
		wr_out_3 <= write_rq_to_Buffer(3);
		wr_out_4 <= write_rq_to_Buffer(4);
end Behavioral;