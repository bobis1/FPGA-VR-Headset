module TMDSEncoder (
    input               CLK,
    input               disEna,
    input       [1:0]   control,
    input       [7:0]   d_in,
    output reg  [9:0]   q_out
);

  reg [8:0] q_m;
  reg [3:0] ones_d_in;
  reg [3:0] ones_q_m;
  reg signed [4:0] diff_q_m;
  reg signed [4:0] disparity = 0;
  integer i;

  always @(*) begin
    ones_d_in = 0;
    for (i = 0; i <= 7; i = i + 1) begin
      if (d_in[i] == 1'b1) begin
        ones_d_in = ones_d_in + 1;
      end
    end
  end

  always @(*) begin
    if (ones_d_in > 4 || (ones_d_in == 4 && d_in[0] == 1'b0)) begin
      q_m[0] = d_in[0];
      q_m[1] = q_m[0] ~^ d_in[1];
      q_m[2] = q_m[1] ~^ d_in[2];
      q_m[3] = q_m[2] ~^ d_in[3];
      q_m[4] = q_m[3] ~^ d_in[4];
      q_m[5] = q_m[4] ~^ d_in[5];
      q_m[6] = q_m[5] ~^ d_in[6];
      q_m[7] = q_m[6] ~^ d_in[7];
      q_m[8] = 1'b0;
    end else begin
      q_m[0] = d_in[0];
      q_m[1] = q_m[0] ^ d_in[1];
      q_m[2] = q_m[1] ^ d_in[2];
      q_m[3] = q_m[2] ^ d_in[3];
      q_m[4] = q_m[3] ^ d_in[4];
      q_m[5] = q_m[4] ^ d_in[5];
      q_m[6] = q_m[5] ^ d_in[6];
      q_m[7] = q_m[6] ^ d_in[7];
      q_m[8] = 1'b1;
    end
  end

  always @(*) begin
    ones_q_m = 0;
    for (i = 0; i <= 7; i = i + 1) begin
      if (q_m[i] == 1'b1) begin
        ones_q_m = ones_q_m + 1;
      end
    end
    diff_q_m = ones_q_m + ones_q_m - 8;
  end

  always @(posedge CLK) begin
    if (disEna == 1'b1) begin
      if (disparity == 0 || ones_q_m == 4) begin
        if (q_m[8] == 1'b0) begin
          q_out <= {~q_m[8], q_m[8], ~q_m[7:0]};
          disparity <= disparity - diff_q_m;
        end else begin
          q_out <= {~q_m[8], q_m[8:0]};
          disparity <= disparity + diff_q_m;
        end
      end else begin
        if ((disparity > 0 && ones_q_m > 4) || (disparity < 0 && ones_q_m < 4)) begin
          q_out <= {1'b1, q_m[8], ~q_m[7:0]};
          if (q_m[8] == 1'b0) begin
            disparity <= disparity - diff_q_m;
          end else begin
            disparity <= disparity - diff_q_m + 2;
          end
        end else begin
          q_out <= {1'b0, q_m[8:0]};
          if (q_m[8] == 1'b0) begin
            disparity <= disparity + diff_q_m - 2;
          end else begin
            disparity <= disparity + diff_q_m;
          end
        end
      end
    end else begin
      case (control)
        2'b00: q_out <= 10'b1101010100;
        2'b01: q_out <= 10'b0010101011;
        2'b10: q_out <= 10'b0101010100;
        2'b11: q_out <= 10'b1010101011;
      endcase
      disparity <= 0;
    end
  end



endmodule
