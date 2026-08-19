module sr_flipflop_tb;

reg S;
reg R;
reg CLK;
wire Q;

sr_flipflop uut(
    .S(S),
    .R(R),
    .CLK(CLK),
    .Q(Q)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin

    S=0; R=0;
    #10;

    S=1; R=0;
    #10;

    S=0; R=1;
    #10;

    S=1; R=1;
    #10;

    $finish;

end

endmodule
