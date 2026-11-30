-- GHDL simulation of the original TMS5220.vhd: applies stim.txt, writes the output change log
library ieee; use ieee.std_logic_1164.all; use ieee.numeric_std.all;
use std.textio.all; use ieee.std_logic_textio.all;
entity tb_golden is end;
architecture sim of tb_golden is
  signal clk : std_logic := '0';
  signal cyc : natural := 0;
  signal cnt : natural range 0 to 2047 := 0;
  signal ena, wsn, rsn : std_logic := '1';
  signal dbus, dout : std_logic_vector(7 downto 0) := (others => '0');
  signal rdyn, intn : std_logic;
  signal spkr : signed(13 downto 0);
  signal done : boolean := false;
begin
  ena <= '1' when cnt + 25 >= 1296 else '0';
  process begin
    while not done loop
      clk <= '1'; wait for 15 ns; clk <= '0'; wait for 15 ns;
    end loop; wait;
  end process;
  process(clk) begin
    if rising_edge(clk) then
      cyc <= cyc + 1;
      if cnt + 25 >= 1296 then cnt <= cnt + 25 - 1296; else cnt <= cnt + 25; end if;
    end if;
  end process;
  dut : entity work.TMS5220 port map (I_OSC => clk, I_ENA => ena, I_WSn => wsn, I_RSn => rsn, I_DATA => '1',
    I_TEST => '1', I_DBUS => dbus, O_DBUS => dout, O_RDYn => rdyn, O_INTn => intn, O_M0 => open, O_M1 => open,
    O_ADD8 => open, O_ADD4 => open, O_ADD2 => open, O_ADD1 => open, O_ROMCLK => open, O_T11 => open,
    O_IO => open, O_PRMOUT => open, O_SPKR => spkr);
  stim : process
    file f : text open read_mode is "stim.txt";
    variable l : line; variable c, w, r : integer; variable d : std_logic_vector(7 downto 0);
  begin
    while not endfile(f) loop
      readline(f, l); read(l, c); read(l, w); read(l, r); hread(l, d);
      while cyc < c loop wait until falling_edge(clk); end loop;   -- cyc counts rising edges seen
      if w = 1 then wsn <= '1'; else wsn <= '0'; end if;
      if r = 1 then rsn <= '1'; else rsn <= '0'; end if;
      dbus <= d;
    end loop;
    done <= true; wait;
  end process;
  mon : process(clk)
    file o : text open write_mode is "golden.txt";
    variable l : line;
    variable last : std_logic_vector(23 downto 0) := (others => 'U');
    variable now_v : std_logic_vector(23 downto 0);
  begin
    if falling_edge(clk) then
      now_v := dout & rdyn & intn & std_logic_vector(spkr);
      if now_v /= last then
        write(l, cyc); write(l, string'(" ")); hwrite(l, now_v); writeline(o, l);
        last := now_v;
      end if;
    end if;
  end process;
end;
