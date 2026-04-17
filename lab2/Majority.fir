FIRRTL version 1.2.0
circuit Majority :
  module Majority :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip a : UInt<1>, flip b : UInt<1>, flip c : UInt<1>, out : UInt<1>} @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 8:14]

    node _res_T = and(io.a, io.b) @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:16]
    node _res_T_1 = and(io.a, io.c) @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:26]
    node _res_T_2 = or(_res_T, _res_T_1) @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:21]
    node _res_T_3 = and(io.b, io.c) @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:36]
    node res = or(_res_T_2, _res_T_3) @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 24:31]
    io.out <= res @[C:\\Digi2\\chisel-lab-master\\chisel-lab-master\\lab2\\src\\main\\scala\\Majority.scala 41:10]

