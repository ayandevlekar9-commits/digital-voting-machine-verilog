module voting_machine(
    input clk,
    input reset,
    input vote_A,
    input vote_B,
    input vote_C,
    input vote_D,
    output reg [7:0] count_A,
    output reg [7:0] count_B,
    output reg [7:0] count_C,
    output reg [7:0] count_D
);

always @(posedge clk or posedge reset)
begin
    if (reset) begin
        count_A <= 0;
        count_B <= 0;
        count_C <= 0;
        count_D <= 0;
    end
    else if (vote_A)
        count_A <= count_A + 1;
    else if (vote_B)
        count_B <= count_B + 1;
    else if (vote_C)
        count_C <= count_C + 1;
    else if (vote_D)
        count_D <= count_D + 1;
end

endmodule