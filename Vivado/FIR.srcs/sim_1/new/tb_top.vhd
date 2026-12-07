library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use STD.TEXTIO.ALL;

entity tb_top is
end entity;

architecture sim of tb_top is
  constant CLK_PERIOD : time := 5 ns;

  signal aclk       : std_logic := '0';
  signal din_valid  : std_logic := '0';
  signal din_ready  : std_logic;
  signal din_data   : std_logic_vector(15 downto 0) := (others => '0');
  signal dout_valid : std_logic;
  signal dout_data  : std_logic_vector(31 downto 0);

  component top
    port (
      aclk       : in  std_logic;
      din_valid  : in  std_logic;
      din_ready  : out std_logic;
      din_data   : in  std_logic_vector(15 downto 0);
      dout_valid : out std_logic;
      dout_data  : out std_logic_vector(31 downto 0)
    );
  end component;

begin
  uut : top
    port map (
      aclk       => aclk,
      din_valid  => din_valid,
      din_ready  => din_ready,
      din_data   => din_data,
      dout_valid => dout_valid,
      dout_data  => dout_data
    );

  clk_gen : process
  begin
    while true loop
      aclk <= '0';
      wait for CLK_PERIOD/2;
      aclk <= '1';
      wait for CLK_PERIOD/2;
    end loop;
  end process;

  stim : process
    -- Relative to Vivado's default XSim simulation working directory.
    file fin : text open read_mode is "../../../../../MATLAB/input.txt";
    variable l : line;
    variable v : integer;
  begin
    wait until rising_edge(aclk);

    while not endfile(fin) loop
      readline(fin, l);
      read(l, v);
      din_data  <= std_logic_vector(to_signed(v, 16));
      din_valid <= '1';

      -- Hold each sample until the FIR Compiler accepts it.
      loop
        wait until rising_edge(aclk);
        exit when din_ready = '1';
      end loop;
    end loop;

    din_valid <= '0';
    wait;
  end process;

end architecture;
