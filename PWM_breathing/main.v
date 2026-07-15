(* top *) module fourbitcounter(
(* iopad_external_pin , clkbuf_inhibit *) input clk,
(* iopad_external_pin *) output clk_en,
(* iopad_external_pin *) output l1,
(* iopad_external_pin *) output l2,
(* iopad_external_pin *) output l3,
(* iopad_external_pin *) output l4,
(* iopad_external_pin *) output len1,
(* iopad_external_pin *) output len2,
(* iopad_external_pin *) output len3,
(* iopad_external_pin *) output len4

);
assign clk_en = 1'b1;
assign len1 = 1'b1;
assign len2 = 1'b1;
assign len3 = 1'b1;
assign len4 = 1'b1;

reg [3:0] out = 4'b0;
reg [19:0] sawcounter= 20'd1_000_000;
reg [19:0] duty = 20'b0;
reg [4:0] duty50c = 5'b0;
reg fade_dir = 1'b1;


always @ (posedge clk) begin
	sawcounter <= sawcounter - 1;
	duty50c <= duty50c + 1;
	
	if(duty50c == 24)begin
		if(fade_dir)begin
			duty <= duty + 1;
		end else begin
			duty <= duty - 1;
		end
		
	end else if(duty50c >= 25)begin
		duty50c <= 5'b0;
	end
	
	if(duty == 1_000_000)begin
		fade_dir <= 1'b0;
	end else if(duty <= 1) begin
		fade_dir <= 1'b1;
	end
	
	
	if(sawcounter <= 1) begin
		sawcounter <= 20'd1_000_000;
	end else begin
		if(sawcounter >= duty)begin
			out <= 4'b1111;
		end else begin
			out <= 4'b0000;
		end
	end
			
end
assign l1 = out[0];
assign l2 = out[1];
assign l3 = out[2];
assign l4 = out[3];

endmodule
