module Majority(
  input   clock,
  input   reset,
  input   io_a, // @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 8:14]
  input   io_b, // @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 8:14]
  input   io_c, // @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 8:14]
  output  io_out // @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 8:14]
);
  assign io_out = io_a & io_b | io_a & io_c | io_b & io_c; // @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:31]
endmodule
