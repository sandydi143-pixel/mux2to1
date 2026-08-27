module mux2to1(
    input d0,
    input d1,
    input s,
    output y
);
    assign y = s ? d1 : d0;
endmodule

module or_using_mux(
    input a,
    input b,
    output y
);
    mux2to1 m1(
        .d0(b),
        .d1(1'b1),
        .s(a),
        .y(y)
    );
endmodule

