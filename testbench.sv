
module tb_voting_machine;

reg clk, reset;
reg vote_A, vote_B, vote_C, vote_D;

wire [7:0] count_A, count_B, count_C, count_D;

// Design instantiation
voting_machine dut (
    .clk(clk),
    .reset(reset),
    .vote_A(vote_A),
    .vote_B(vote_B),
    .vote_C(vote_C),
    .vote_D(vote_D),
    .count_A(count_A),
    .count_B(count_B),
    .count_C(count_C),
    .count_D(count_D)
);

// Clock generation
initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Waveform generation
initial
begin
    $dumpfile("voting.vcd");
    $dumpvars(0, tb_voting_machine);
end

// Display vote counts
initial
begin
    $monitor("Time=%0t A=%d B=%d C=%d D=%d",
    $time, count_A, count_B, count_C, count_D);
end

// Voting operations
initial
begin
    reset = 1;
    vote_A = 0;
    vote_B = 0;
    vote_C = 0;
    vote_D = 0;

    #10;
    reset = 0;

    #10;
    vote_A = 1;

    #10;
    vote_A = 0;
    vote_B = 1;

    #10;
    vote_B = 0;
    vote_A = 1;

    #10;
    vote_A = 0;
    vote_D = 1;

    #10;
    vote_D = 0;

    #20;
    $finish;
end

endmodule
