module tb_or_using_mux;
    reg a,b;
    wire y;

    or_using_mux dut(a,b,y);

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0,tb_or_using_mux);
        a=0;b=0; #10;
        a=0;b=1; #10;
        a=1;b=0; #10;
        a=1;b=1; #10;

        $finish;
    end
endmodule