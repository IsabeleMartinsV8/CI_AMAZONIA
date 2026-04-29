// THIS FILE IS A TESTBENCH TO MOORE FINAL STATE MACHINE THAT DETECT SEQUENTIAL OF 101

module tb_moore_detector_sequential_101;
  logic clk;
  logic ctrl_rst;
  logic data_in;
  logic sequence_detected;


  moore_detector_sequential_101 dut (
      .ctrl_rst          (ctrl_rst),
      .clk               (clk),
      .data_in           (data_in),
      .sequencie_detected(sequence_detected)
  );

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  task send_bit(input logic bit_value);
    begin
      data_in = bit_value;
      @(posedge clk);
    end
  endtask

  initial begin
    $monitor("rst=%b | current=%b | data_in=%b | next=%b | detected=%b", ctrl_rst,
             dut.current_state, data_in, dut.next_state, sequence_detected);

    ctrl_rst = 0;
    data_in  = 0;

    #10;
    ctrl_rst = 1;

    send_bit(1);
    send_bit(0);
    send_bit(1);

    send_bit(0);
    send_bit(1);
  end
endmodule
