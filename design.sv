module password_lock (
    input clk,
    input reset,
    input data_in,
    input check,
    output reg unlock,
    output reg error
);

    reg [3:0] password_reg;

    // Shift register
    always @(posedge clk or posedge reset)
    begin
        if (reset)
            password_reg <= 4'b0000;

        else
            password_reg <= {password_reg[2:0], data_in};
    end

    // Password comparison
    always @(*)
    begin
        unlock = 0;
        error  = 0;

        if (check)
        begin
            if (password_reg == 4'b1011)
                unlock = 1;
            else
                error = 1;
        end
    end

endmodule
