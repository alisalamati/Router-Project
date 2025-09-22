library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity FIFO_Register is
port(
		clk: in std_logic;
		reset: in std_logic;
		wr_addr: in unsigned (1 downto 0);
		wr_data: in std_logic_vector(11 downto 0); --is data from PE??
		-- wr_en: in std_logic; --and full, wr
		rd_addr: in unsigned (1 downto 0);
		rd_data: out std_logic_vector(11 downto 0) --req_to_arb_must be check??
		);
	end FIFO_Register;
	
architecture behavior of FIFO_Register is

        -- Declare a memory array to hold 2 registers (12-bit wide each)
        type register_array is array (0 to 3) of STD_LOGIC_VECTOR(11 downto 0);
        signal registers : register_array := (others => (others => '0')); --first others is for cover 2reg and the second one cover the each 12 bit of registers.
    
	begin
		--state register
		process(clk, reset)
			begin
				if reset = '1' then
					registers <= (others => (others => '0'));
				elsif rising_edge(clk) then
					-- if wr_en = '1' then
						registers(to_integer(wr_addr)) <= wr_data; --when clk rised you write the data because the condition of w_en checked by arbiter.
					-- end if;
                end if;
        end process;
		
        -- next state logic (combinational)
        process(rd_addr, registers)
			begin
				rd_data <= registers(to_integer(rd_addr));
			end process;
    
        
    end behavior;	