`include "vending_machine_def.v"

module vending_machine (

	clk,							// Clock signal
	reset_n,						// Reset signal (active-low)

	i_input_coin,				// coin is inserted.
	i_select_item,				// item is selected.
	i_trigger_return,			// change-return is triggered

	o_available_item,			// Sign of the item availability
	o_output_item,			// Sign of the item withdrawal
	o_return_coin				// Sign of the coin return
);

	// Ports Declaration
	// Do not modify the module interface
	input clk;
	input reset_n;

	input [`kNumCoins-1:0] i_input_coin;
	input [`kNumItems-1:0] i_select_item;
	input i_trigger_return;

	output reg [`kNumItems-1:0] o_available_item;
	output reg [`kNumItems-1:0] o_output_item;
	output reg [`kNumCoins-1:0] o_return_coin;

	// Normally, every output is register,
	//   so that it can provide stable value to the outside.

//////////////////////////////////////////////////////////////////////	/

	//we have to return many coins
	reg [`kCoinBits-1:0] returning_coin_0;
	reg [`kCoinBits-1:0] returning_coin_1;
	reg [`kCoinBits-1:0] returning_coin_2;
	reg block_item_0;
	reg block_item_1;

	//check timeout
	reg [3:0] stopwatch;

	//when return triggered
	reg have_to_return;
	reg  [`kTotalBits-1:0] return_temp;
	reg [`kTotalBits-1:0] temp;

////////////////////////////////////////////////////////////////////////

	// Net constant values (prefix kk & CamelCase)
	// Please refer the wikepedia webpate to know the CamelCase practive of writing.
	// http://en.wikipedia.org/wiki/CamelCase
	// Do not modify the values.
	wire [31:0] kkItemPrice [`kNumItems-1:0];	// Price of each item
	wire [31:0] kkCoinValue [`kNumCoins-1:0];	// Value of each coin
	assign kkItemPrice[0] = 400;
	assign kkItemPrice[1] = 500;
	assign kkItemPrice[2] = 1000;
	assign kkItemPrice[3] = 2000;
	assign kkCoinValue[0] = 100;
	assign kkCoinValue[1] = 500;
	assign kkCoinValue[2] = 1000;


	// NOTE: integer will never be used other than special usages.
	// Only used for loop iteration.
	// You may add more integer variables for loop iteration.
	integer i, j, k,l,m,n;

	// Internal states. You may add your own net & reg variables.
	reg [`kTotalBits-1:0] current_total;
	reg [`kItemBits-1:0] num_items [`kNumItems-1:0];
	reg [`kCoinBits-1:0] num_coins [`kNumCoins-1:0];

	// Next internal states. You may add your own net and reg variables.
	reg [`kTotalBits-1:0] current_total_nxt;
	reg [`kItemBits-1:0] num_items_nxt [`kNumItems-1:0];
	reg [`kCoinBits-1:0] num_coins_nxt [`kNumCoins-1:0];

	// Variables. You may add more your own registers.
	reg [`kTotalBits-1:0] input_total, output_total, return_total_0,return_total_1,return_total_2;
	reg [`kTotalBits-1:0] return_total;

	// Combinational logic for the next states
	always @(*) begin
		// TODO: current_total_nxt
		// You don't have to worry about concurrent activations in each input vector (or array).
		current_total_nxt = current_total;
		
		// vending machine에 넣은 돈
		input_total = i_input_coin[0] * kkCoinValue[0] + i_input_coin[1] * kkCoinValue[1] + i_input_coin[2] * kkCoinValue[2];


		// Calculate the next current_total state. current_total_nxt =
		current_total_nxt = current_total + input_total - output_total - return_total;



	end


	// Combinational logic for the outputs
	always @(*) begin
	// TODO: o_available_item
		if (current_total >= kkItemPrice[3]) begin
			o_available_item = 4'b1111;
		end 
		
		else if (current_total >= kkItemPrice[2]) begin
			o_available_item = 4'b0111;
		end 
		
		else if (current_total >= kkItemPrice[1]) begin
			o_available_item = 4'b0011;
		end 
		
		else if (current_total >= kkItemPrice[0]) begin
			o_available_item = 4'b0001;
		end 
		
		else begin
			o_available_item = 4'b0000;
		end	
	
	

	// TODO: o_output_item

		output_total = 0;
		o_output_item = 4'b0000; // 초기값 세팅

		case (i_select_item)
			4'b0001: begin
				if (o_available_item[0]) begin
					o_output_item = 4'b0001;
					output_total = kkItemPrice[0];
				end
			end

			4'b0010: begin
				if (o_available_item[1]) begin
					o_output_item = 4'b0010;
					output_total = kkItemPrice[1];
				end
			end

			4'b0100: begin
				if (o_available_item[2]) begin
					o_output_item = 4'b0100;
					output_total = kkItemPrice[2];
				end
			end

			4'b1000: begin
				if (o_available_item[3]) begin
					o_output_item = 4'b1000;
					output_total = kkItemPrice[3];
				end
			end

			default: begin 
				o_output_item = 4'b0000;
				output_total = 0;
			end
		endcase

		
	
	// Implement o.return
		return_total = 0;
		o_return_coin = 3'b000; // 초기값 세팅

		if (return_temp == 1) begin
			if (current_total >= 1000) begin
				return_total_0 = 0;
				return_total_1 = 0;	
				return_total_2 = 1000;
				o_return_coin = 3'b100;
			end 
			
			else if (current_total >= 500) begin
				return_total_0 = 0;
				return_total_1 = 500;
				return_total_2 = 0;
				o_return_coin = 3'b010;
			end 
			
			else if (current_total >= 100) begin
				return_total_0 = 100;
				return_total_1 = 0;	
				return_total_2 = 0;
				o_return_coin = 3'b001;
			end 
			
			else begin
				return_total_0 = 0;
				return_total_1 = 0;	
				return_total_2 = 0;
				o_return_coin = 3'b000;
			end

			return_total = return_total_0 + return_total_1 + return_total_2;
    	end
	


	end

	// Sequential circuit to reset or update the states
	always @(posedge clk) begin
		if (!reset_n) begin
			// TODO: reset all states.
			current_total <= 0;
			output_total <= 0;
			return_total <= 0;
			o_output_item <= 0;
			o_return_coin <= 0;
			stopwatch <=0;
			return_temp <= 0;



		end
		else begin
			// TODO: update all states.
			current_total <= current_total_nxt;
		
			

/////////////////////////////////////////////////////////////////////////

			// decreas stopwatch
			if (input_total != 0 || output_total != 0) begin
				stopwatch <= 0;
			end 
			else begin
				stopwatch <= stopwatch + 1;
			end
			



			//if you have to return some coins then you have to turn on the bit
			if (i_trigger_return == 1) begin
				return_temp <= 1;
			end
			
			else if (stopwatch >= 10) begin
				return_temp <= 1;
			end

			else if (current_total < 100) begin
				return_temp <= 0;
			end
			
			




/////////////////////////////////////////////////////////////////////////
		end		   //update all state end
	end	   //always end

endmodule
