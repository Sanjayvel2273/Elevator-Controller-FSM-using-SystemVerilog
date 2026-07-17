// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_elevator;

logic clk;
logic rst;
logic emergency;
logic [3:0] floor_req;

logic [1:0] current_floor;
logic [1:0] state;


elevator_fsm DUT(

        .clk(clk),
        .rst(rst),
        .emergency(emergency),
        .floor_req(floor_req),
        .current_floor(current_floor),
        .state(state)

);


//---------------CLOCK-----------------

always #5 clk = ~clk;


//---------------TESTCASES--------------

initial begin

    clk = 0;
    rst = 1;
    emergency = 0;
    floor_req = 4'd0;

    #10
    rst = 0;

    #10
    // Ground -> 2nd floor
    floor_req = 4'd2;
  
    #20
    // 2nd -> 3rd floor
    floor_req = 4'd3;
    

    #20
    // 3rd -> 1st floor
    floor_req = 4'd1;
   

    #10
    // 1st -> Ground
    floor_req = 4'd0;
    

    #20
    // Emergency condition
    emergency = 1;
    
    #20
    emergency = 0;

    #10
    // Ground -> 3rd floor
    floor_req = 4'd3;
    
    #20
    rst = 1;

    #50
    $finish;

end



//--------------MONITOR-----------------

initial begin

    $monitor("Time=%0t | State=%b | Current Floor=%b | Request=%d | Emergency=%b",
              $time,
              state,
              current_floor,
              floor_req,
              emergency);

end

//--------------SIMULATION_WAVE_GENERATION-----------

initial begin

$dumpfile("elevator_fsm.vcd");
$dumpvars(0,tb_elevator);

end

endmodule