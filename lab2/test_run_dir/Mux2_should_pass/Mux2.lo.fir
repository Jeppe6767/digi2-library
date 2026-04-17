FIRRTL version 1.2.0
circuit Mux2 :
  module Mux2 :
    input clock : Clock
    input reset : UInt<1>
    input io_a : UInt<1> @[\\src\\main\\scala\\Mux2.scala 4:14]
    input io_b : UInt<1> @[\\src\\main\\scala\\Mux2.scala 4:14]
    input io_sel : UInt<1> @[\\src\\main\\scala\\Mux2.scala 4:14]
    output io_y : UInt<1> @[\\src\\main\\scala\\Mux2.scala 4:14]

    node _T = eq(io_sel, UInt<1>("h0")) @[\\src\\main\\scala\\Mux2.scala 18:13]
    node _T_1 = eq(io_sel, UInt<1>("h0")) @[\\src\\main\\scala\\Mux2.scala 18:31]
    node _T_2 = or(_T, _T_1) @[\\src\\main\\scala\\Mux2.scala 18:25]
    node _GEN_0 = mux(_T_2, io_a, io_b) @[\\src\\main\\scala\\Mux2.scala 18:40 19:9 22:11]
    node res = _GEN_0 @[\\src\\main\\scala\\Mux2.scala 14:17]
    io_y <= res @[\\src\\main\\scala\\Mux2.scala 26:8]
