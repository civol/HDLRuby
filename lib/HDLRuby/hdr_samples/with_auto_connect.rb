# A test of auto connection.


system :adder8 do
  [8].input :x, :y
  [8].output :z

  z <= x + y
end

system :adder do |n|
  [n].input :x, :y
  [n].output :s

  s <= x + y
end


# A benchmark for testing the auto connection.
system :auto_connect_bench do

  [8].inner :x, :y, :z #, :s # For checking non-existant signal

  adder8(:my_adder8).auto_connect
  adder(8).(:my_adder).auto_connect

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
