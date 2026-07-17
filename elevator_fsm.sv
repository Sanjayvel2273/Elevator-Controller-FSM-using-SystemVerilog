`timescale 1ns/1ps

module elevator_fsm(

    input  logic       clk,
    input  logic       rst,
    input  logic       emergency,
    input  logic [3:0] floor_req,

    output logic [1:0] current_floor,
    output logic [1:0] state

);

//-------------STATE ENCODING----------------

typedef enum logic [1:0]{
    IDLE       = 2'b00,
    MOVE_UP    = 2'b01,
    MOVE_DOWN  = 2'b10,
    EMERGENCY  = 2'b11
}state_t;

state_t next_state;


//-------------FLOOR ENCODING----------------

localparam GROUND = 2'b00;
localparam FIRST  = 2'b01;
localparam SECOND = 2'b10;
localparam THIRD  = 2'b11;


//-------------NEXT STATE LOGIC---------------

always_comb
begin

    if(emergency)
        next_state = EMERGENCY;

    else begin

        case(floor_req)

            4'd0:
                if(current_floor == GROUND)
                    next_state = IDLE;
                else
                    next_state = MOVE_DOWN;
                 

            4'd1:
                if(current_floor < FIRST)
                    next_state = MOVE_UP;
                else if(current_floor > FIRST)
                    next_state = MOVE_DOWN;
                else
                    next_state = IDLE;


            4'd2:
                if(current_floor < SECOND)
                    next_state = MOVE_UP;
                else if(current_floor > SECOND)
                    next_state = MOVE_DOWN;
                else
                    next_state = IDLE;


            4'd3:
                if(current_floor < THIRD)
                    next_state = MOVE_UP;
                else if(current_floor > THIRD)
                    next_state = MOVE_DOWN;
                else
                    next_state = IDLE;

            default:
                next_state = IDLE;

        endcase

    end

end



//-------------STATE REGISTER----------------

always_ff @(posedge clk or posedge rst)
begin

    if(rst)
        state <= IDLE;

    else
        state <= next_state;

end



//-------------FLOOR MOVEMENT LOGIC-----------

always_ff @(posedge clk or posedge rst)
begin

    if(rst)
        current_floor <= GROUND;

    else if(!emergency)
    begin

        case(state)

            MOVE_UP:
                if(current_floor != THIRD)
                    current_floor <= current_floor + 1;

            MOVE_DOWN:
                if(current_floor != GROUND)
                    current_floor <= current_floor - 1;

            default:
                current_floor <= current_floor;

        endcase

    end

end
endmodule
