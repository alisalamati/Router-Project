library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity FIFO_Top is
    port(
        clk, reset: in std_logic;
        wr_request, grant_in: in std_logic; --wr. rd,  receive write request from adjacent arbiter
        data: in std_logic_vector(11 downto 0); --wr_data,  income packet
        output_B: out std_logic_vector(11 downto 0); --rd_data output packet
        credit_out: out std_logic --full  --credit_out will be send its value to adjacent arbiter and credit_in is full signal from adjacent arbiter that arbiter will be consider
    );
end FIFO_Top;

architecture behavior of FIFO_Top is
		signal wr_addr, rd_addr: unsigned(1 downto 0);	
		signal empty: std_logic; --signal not connected to any component because when an request came to arbiter we know that the related port dosen't empty

    component FIFO_Controller
        port(
            clk, reset: in std_logic;
            wr, rd: in std_logic;
            full, empty: out std_logic;
            wr_addr, rd_addr: out unsigned(1 downto 0)
        );
    end component;

    component FIFO_Register
        port(
            clk, reset: in std_logic;
            wr_addr: in unsigned(1 downto 0);
            wr_data: in std_logic_vector(11 downto 0);
            -- wr_en: in std_logic;
            rd_addr: in unsigned(1 downto 0);
            rd_data: out std_logic_vector(11 downto 0)
        );
    end component;

begin

    -- اتصال FIFO_Controller
    CTRL: FIFO_Controller
        port map(
            clk => clk,
            reset => reset,
            wr => wr_request,
            rd => grant_in,
            full => credit_out,
            empty =>  empty,
            wr_addr => wr_addr,
            rd_addr => rd_addr
        );

    -- اتصال FIFO_Register
    REG: FIFO_Register
        port map(
            clk => clk,
            reset => reset,
            wr_addr => wr_addr,
            wr_data => data, --income packet
			-- wr_en => wr_en,
            rd_addr => rd_addr,
            rd_data => output_B   --output packet
        );
		-- credit_out <= full_internal;
		-- wr_en <= not full_internal and wr_request;
end behavior;