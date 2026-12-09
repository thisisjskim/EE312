module ALU(A,B,OP,C,ZERO);

	input wire [31:0] A;
	input wire [31:0] B;
	input wire [3:0]  OP;
	output reg [31:0] C;
	output wire 	  ZERO;
	
	reg [31:0] C = 0;


	always @* begin
	ZERO = 1'b0;
		case(OP)
			4'b0000: begin // ADD
				C = A + B;
				
			end

			4'b0001: begin // SUB
				C = A - B;	
				if (C == 0) begin
					ZERO = 0;
				end

			end

			4'b0010: begin // AND
				C = A&B;
			end

			4'b0011: begin // OR
				C = A|B;
			end
			
            4'b0100: begin // XOR
				C = A^B;
			end

            4'b0101: begin // SLL, SLLI
				C = A << B[4:0]
            end

            4'b0110: begin // SRL, SRLI 
				C = A >> B[4:0]
            end

            4'b0110: begin // SRA, SRAI
                C = $signed(A) >>> B[4:0]
            end
			
            4'b0001: begin // SLT, SLTI, BLT
				C = ($signed(A) < $signed(B)) ? 1 : 0
				if (C==1) begin
					ZERO = 1;
				end

			end

			4'b0010: begin // SLTU, SLTIU, BLTU
				C = (A < B) ? 1 : 0
				C = ($signed(A) < $signed(B)) ? 1 : 0
				if (C==1) begin
					ZERO = 1;
				end
			end

			4'b0011: begin // MULT
				C = A * B
			end
			
            4'b0100: begin // MODULO
				C = A % B
			end

            4'b0101: begin // IS_EVEN
                C = (A[0]==0) ? 1 : 0
            end

		endcase
	end




endmodule
