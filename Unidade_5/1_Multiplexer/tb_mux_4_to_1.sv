module tb_mux_4_to_1;

    parameter DATA_WIDTH = 8;

    logic [DATA_WIDTH-1:0] D0, D1, D2, D3;
    logic [1:0] S;
    logic [DATA_WIDTH-1:0] Y;

    mux_4_to_1 uut (
        .D0(D0),
        .D1(D1),
        .D2(D2),
        .D3(D3),
        .S(S),
        .Y(Y)
    );

    initial begin
        D0 = 8'hA1;
        D1 = 8'hB2;
        D2 = 8'hC3;
        D3 = 8'hD4;

        S = 2'b00; #10;
        $display("S=%b | Y=%h | Esperado=%h", S, Y, D0);

        S = 2'b01; #10;
        $display("S=%b | Y=%h | Esperado=%h", S, Y, D1);

        S = 2'b10; #10;
        $display("S=%b | Y=%h | Esperado=%h", S, Y, D2);

        S = 2'b11; #10;
        $display("S=%b | Y=%h | Esperado=%h", S, Y, D3);

        $finish;
    end

endmodule
