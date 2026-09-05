# Test the expression decodor syntatic sugars.

# A benchmark for the expression decoder.
system :expr_decoder_bench do
  [8].inner :x, :y, :z, :s
  inner :a,:b,:c, :u, :v, :w

  seq do
    [u,v,w] <= decoder(x,y,z).(1,2,3).(1,2).(nil,nil,3)
    [a,b,c] <= decoder(x,1,2,3)
  end

  timed do
    !10.ns
    x <= 0
    y <= 1
    z <= 2
    !10.ns
    x <= 0
    y <= 1
    z <= 3
    !10.ns
    x <= 1
    y <= 2
    z <= 0
    !10.ns
    x <= 1
    y <= 2
    z <= 3
    !10.ns
    x <= 2
    !10.ns
    x <= 3
    !10.ns
  end
end

