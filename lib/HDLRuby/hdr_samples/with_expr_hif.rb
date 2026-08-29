# Test the expression if syntatic sugars.

# A benchmark for the expression if.
system :expr_if_bench do
  [8].inner :x, :y, :z, :a, :b, :c, :d, :u, :v, :w, :s

  seq do
    u <= hif(x < y, a, b)
    v <= hif(x < y, a).(b)
    w <= hif(x < y, a).(x < z, b, c)
    s <= hif(x < y, a).(x < z, b).(y < z, c, d)
  end

  timed do
    !10.ns
    a <= 1
    b <= 2
    c <= 3
    d <= 4
    x <= 0
    y <= 1
    z <= 2
    !10.ns
    x <= x + 1
    !10.ns 
    x <= x + 1
    !10.ns
    x <= x + 1
    !10.ns
    y <= x
    !10.ns
  end
end

