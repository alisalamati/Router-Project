library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity crossbar_switch is
   
    port (
        
		select_mux_N,select_mux_E,select_mux_S,select_mux_W,select_mux_L : in STD_LOGIC_VECTOR(2 downto 0); --select_mux
		
		data_input0, data_input1, data_input2, data_input3, data_input4: in STD_LOGIC_VECTOR(11 downto 0); --from buffer, north, east, ....
		data_output0, data_output1, data_output2, data_output3, data_output4: out STD_LOGIC_VECTOR(11 downto 0) --send to adjacent buffer,north
		
    );
end crossbar_switch;

architecture Behavioral of crossbar_switch is
	
	
begin	

	with select_mux_N select
		data_output0 <= data_input4 when "101",
						data_input3 when "100",
						data_input2 when "011",
						data_input1 when "010",
					    (others => '0') when others;
						
	with select_mux_E select
		data_output1 <= data_input4 when "101",
						data_input3 when "100",
						data_input2 when "011",
						data_input0 when "001",
					    (others => '0') when others;
						
	with select_mux_S select
		data_output2 <= data_input4 when "101",
						data_input3 when "100",
						data_input1 when "010",
						data_input0 when "001",
					    (others => '0') when others;
	with select_mux_W select
		data_output3 <= data_input4 when "101",
						data_input2 when "011",
						data_input1 when "010",
						data_input0 when "001",
					    (others => '0') when others;	
						
	with select_mux_L select
		data_output4 <= data_input3 when "100",
						data_input2 when "011",
						data_input1 when "010",
						data_input0 when "001",
					    (others => '0') when others;						
		end Behavioral;