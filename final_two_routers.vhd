library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.Numeric_STD.all;

entity final_two_routers is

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
end final_two_routers;

architecture behavior of final_two_routers is

component Router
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
end component;
	signal t_r_6, t_r_5: STD_LOGIC_VECTOR(11 downto 0);
	signal wr_in_1_r5,wr_in_2_r1,wr_in_3_r6,wr_in_0_r9: STD_LOGIC := '0';
	signal wr_in_1_r4,wr_in_4_r5,wr_in_2_r2,wr_in_3_r7,wr_in_0_r10,wr_in_4_r6: STD_LOGIC := '0';

	constant	r_num5: unsigned:="00101"; --Router5
	constant	r_num6: unsigned:="00110"; --Router6
begin

Router5: Router
		port map(
		clk => clk,
		reset => reset,
		r_num => r_num5,
		wr_in_0 => wr_from_1,
		wr_in_1	=> wr_in_1_r5, --between 5 and 6
		wr_in_2	=> wr_from_9,
		wr_in_3	=> wr_from_4,
		wr_in_4	=> wr_from_L5,
		wr_out_0=> wr_in_2_r1,
		wr_out_1=> wr_in_3_r6,
		wr_out_2=> wr_in_0_r9,
		wr_out_3=> wr_in_1_r4,
		wr_out_4=> wr_in_4_r5,
		
		packet_in_0 => from_router_1,
		packet_in_1 => t_r_5,
		packet_in_2 => from_router_9,
		packet_in_3 => from_router_4,
		packet_in_4 => from_local_5,
		packet_out_0 => to_router_1, --input from 1
		packet_out_1 => t_r_6, --to_router_6,
		packet_out_2 => to_router_9,
		packet_out_3 => to_router_4,
		packet_out_4 => to_local_5	
		);
		
Router6: Router
		port map(
		clk => clk,
		reset => reset,
		r_num => r_num6,
		wr_in_0 => wr_from_2,
		wr_in_1	=> wr_from_7, --between 5 and 6
		wr_in_2	=> wr_from_10,
		wr_in_3	=> wr_in_3_r6,
		wr_in_4	=> wr_from_L6,
		wr_out_0=> wr_in_2_r2,
		wr_out_1=> wr_in_3_r7,
		wr_out_2=> wr_in_0_r10,
		wr_out_3=> wr_in_1_r5,
		wr_out_4=> wr_in_4_r6,

		packet_in_0 => from_router_2,
		packet_in_1 => from_router_7,
		packet_in_2 => from_router_10,
		packet_in_3 => t_r_6,
		packet_in_4 => from_local_6,
		packet_out_0 => to_router_2,
		packet_out_1 => to_router_7,
		packet_out_2 => to_router_10,
		packet_out_3 => t_r_5, --to_router_5,
		packet_out_4 => to_local_6	
		);
end behavior;