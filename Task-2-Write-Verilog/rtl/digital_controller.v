// Code your design here
module digital_controller (reset, enable, a, b, y);

    input wire reset;
    input wire enable;
    input wire a;
    input wire b;
    output wire y;

    assign y = ~reset & enable & a & b;

endmodule
