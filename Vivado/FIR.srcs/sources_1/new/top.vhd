library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top is
  port (
    aclk       : in  std_logic;

    din_valid  : in  std_logic;
    din_ready  : out std_logic;
    din_data   : in  std_logic_vector(15 downto 0);

    dout_valid : out std_logic;
    dout_data  : out std_logic_vector(31 downto 0)
  );
end entity top;

architecture rtl of top is

  component fir_compiler_0
    port (
      aclk              : in  std_logic;
      s_axis_data_tvalid : in  std_logic;
      s_axis_data_tready : out std_logic;
      s_axis_data_tdata  : in  std_logic_vector(15 downto 0);
      m_axis_data_tvalid : out std_logic;
      m_axis_data_tdata  : out std_logic_vector(31 downto 0)
    );
  end component;

  signal din_valid_i : std_logic;

begin

  din_valid_i <= din_valid;

  u_fir : fir_compiler_0
    port map (
      aclk              => aclk,
      s_axis_data_tvalid => din_valid_i,
      s_axis_data_tready => din_ready,
      s_axis_data_tdata  => din_data,
      m_axis_data_tvalid => dout_valid,
      m_axis_data_tdata  => dout_data
    );

end architecture rtl;
