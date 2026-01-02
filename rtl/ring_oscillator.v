`timescale 1ns/1ps

module ring_oscillator(input en, output op);
    
    wire [6:0]w;
    wire fb;
        
    `ifdef SIM
        assign fb = #1 (en) ? w[6] : 1'b0;
    `else
        assign fb = (en) ? w[6] : 1'b0;
    `endif
    
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv0 (.I0(fb), .O(w[0]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv1 (.I0(w[0]), .O(w[1]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv2 (.I0(w[1]), .O(w[2]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv3 (.I0(w[2]), .O(w[3]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv4 (.I0(w[3]), .O(w[4]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv5 (.I0(w[4]), .O(w[5]));
    (* KEEP = "true", DONT_TOUCH = "true" *)
    LUT1 #(.INIT(2'b01)) inv6 (.I0(w[5]), .O(w[6]));
    
    assign op = w[6];
    
endmodule
