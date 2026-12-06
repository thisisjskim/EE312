`timescale 1ns / 100ps

module ALU(A,B,OP,C,Cout);

	input [15:0]A;
	input [15:0]B;
	input [3:0]OP;
	output [15:0]C;
	output Cout;
	
	reg [15:0] C = 0;
	reg Cout;
	reg [15:0]temp;

	always @* begin
	Cout = 1'b0;
		case(OP)
			4'b0000: begin // ADD
				C = A + B;
				if (A[15] == B[15]) begin
					Cout = (C[15] == A[15]) ? 0 : 1;
				end
			end

			4'b0001: begin // SUB
				C = A - B;
				if (A[15] != B[15]) begin
					Cout = (C[15] == A[15]) ? 0 : 1;
				end
			end

			4'b0010: begin // AND
				C = A&B;
			end

			4'b0011: begin // OR
				C = A|B;
			end

			4'b0100: begin // NAND
				C = ~(A&B);
			end

			4'b0101: begin // NOR
				C = ~(A|B);
			end

			4'b0110: begin // XOR
				C = A^B;
			end

			4'b0111: begin // XNOR
				C = ~(A^B);
			end

			4'b1000: begin // ID
				C = A;
			end

			4'b1001: begin // NOT
				C = ~A;
			end

			4'b1010: begin // LRS
				C = A >> 1;
			end

			4'b1011: begin // ARS
				C = {A[15],A[15:1]};
			end

			4'b1100: begin // RR
				C = {A[0],A[15:1]};
			end

			4'b1101: begin // LLS
				C = A << 1;
			end

			4'b1110: begin // ALS
				C = A <<< 1;
			end

			4'b1111: begin // RL
				C = {A[14:0],A[15]};
			end

		endcase
	end




endmodule
