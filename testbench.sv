module tb_password_lock;

    reg clk, reset, data_in, check;

    wire unlock, error;

    password_lock uut (
        .clk(clk),
        .reset(reset),
        .data_in(data_in),
        .check(check),
        .unlock(unlock),
        .error(error)
    );

    always #5 clk = ~clk;

    initial
    begin
        clk = 0;
        reset = 1;
        data_in = 0;
        check = 0;

        #10 reset = 0;

        // Enter 1011
        #5 data_in = 1;
        #10 data_in = 0;
        #10 data_in = 1;
        #10 data_in = 1;

        #5 check = 1;

        #10 check = 0;

        #10 reset = 1;

        #10 reset = 0;

        // Enter wrong password 1100
        #5 data_in = 1;
        #10 data_in = 1;
        #10 data_in = 0;
        #10 data_in = 0;

        #5 check = 1;

        #10 $finish;
    end

    initial
    begin
        $monitor(
        "Time=%0t Input=%b Register=%b Unlock=%b Error=%b",
        $time, data_in, uut.password_reg, unlock, error
        );
    end

endmodule
