# A test of auto connection.


system :adder do
  [8].input :x, :y
  [8].output :z

  z <= x + y
end


# A benchmark for testing the auto connection.
system :auto_connect_bench do

  [8].inner :x, :y, :z

  adder(:my_adder).auto_connect

  timed do
    x <= 0
    y <= 0
    !10.ns
    x <= x + 1
    !10.ns
    y <= y + 1
    !10.ns
    x <= x + 1
    !10.ns
    y <= y + 1
    !10.ns
  end
end
