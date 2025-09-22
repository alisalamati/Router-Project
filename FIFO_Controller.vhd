library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity FIFO_Controller is
    port(
        clk, reset: in std_logic;
        wr, rd: in std_logic;
        full, empty: out std_logic;
        wr_addr, rd_addr: out unsigned(1 downto 0)
    );
end FIFO_Controller;

architecture behavior of FIFO_Controller is
    signal wr_ptr_next, rd_ptr_next: unsigned(2 downto 0) := (others=>'0');
    signal wr_ptr_now, rd_ptr_now: unsigned(2 downto 0):=(others=>'0');
    signal internal_full, internal_empty: std_logic := '0';
begin
    -- state register
    process(clk, reset)
    begin
        if reset = '1' then
            wr_ptr_now <= (others => '0');
            rd_ptr_now <= (others => '0');
        elsif rising_edge(clk) then
            wr_ptr_now <= wr_ptr_next;
            rd_ptr_now <= rd_ptr_next;
        end if;
    end process;

    -- combinational logic for flags
    process(wr_ptr_now, rd_ptr_now)
    begin
        if wr_ptr_now(2) /= rd_ptr_now(2) and wr_ptr_now(1 downto 0) = rd_ptr_now(1 downto 0) then
            internal_full <= '1';
            internal_empty <= '0';
            full <= '1';
            empty <= '0';
        elsif wr_ptr_now = rd_ptr_now then
            internal_full <= '0';
            internal_empty <= '1';
            full <= '0';
            empty <= '1';
        else
            internal_full <= '0';
            internal_empty <= '0';
            full <= '0';
            empty <= '0';
        end if;
    end process;

    -- combinational logic for next state and addresses
    process(wr_ptr_now, rd_ptr_now, wr, rd, internal_full, internal_empty)
    begin
        wr_ptr_next <= wr_ptr_now; --if condiotion was true the next will be changed
        rd_ptr_next <= rd_ptr_now;
			
        if wr = '1' and internal_full = '0' then
            if wr_ptr_now(1 downto 0) = "11" then
                wr_ptr_next(2) <= not wr_ptr_now(2);
                wr_ptr_next(1 downto 0) <= "00";
            else
                wr_ptr_next <= wr_ptr_now+ 1;
            end if;
        end if;

        if rd = '1' and internal_empty = '0' then
            if rd_ptr_now(1 downto 0) = "11" then
                rd_ptr_next(2) <= not rd_ptr_now(2);
                rd_ptr_next(1 downto 0) <= "00";
            else
                rd_ptr_next <= rd_ptr_now + 1;
            end if;
        end if;
    end process;
	
	wr_addr <= wr_ptr_now(1 downto 0);
    rd_addr <= rd_ptr_now(1 downto 0);
end behavior;