system :with_hbreak do

    # The clock and reset
    inner :clk, :rst

    # A counter.
    [8].inner :count

    par(clk.posedge) do
      hif(rst) do
        count <= 0
        hbreak
      end
      # helse { count <= count + 1 }
      count <= count + 1
    end


    timed do
        clk <= 0
        rst <= 0
        !10.ns
        clk <= 1
        !10.ns
        clk <= 0
        rst <= 1
        !10.ns
        clk <= 1
        !10.ns
        clk <= 0
        rst <= 0
        !10.ns
        clk <= 1
        !10.ns
        64.times do
            clk <= 0
            !10.ns
            clk <= 1
            !10.ns
        end
    end
end
