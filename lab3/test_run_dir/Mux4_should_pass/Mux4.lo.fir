FIRRTL version 1.2.0
circuit Mux4 :
  module Mux2 :
    input clock : Clock
    input reset : UInt<1>
    input io_a : UInt<1> @[\\src\\main\\scala\\Mux2.scala 9:14]
    input io_b : UInt<1> @[\\src\\main\\scala\\Mux2.scala 9:14]
    input io_sel : UInt<1> @[\\src\\main\\scala\\Mux2.scala 9:14]
    output io_y : UInt<1> @[\\src\\main\\scala\\Mux2.scala 9:14]

    node _T = eq(io_sel, UInt<1>("h1")) @[\\src\\main\\scala\\Mux2.scala 17:16]
    node _GEN_0 = mux(_T, io_b, io_a) @[\\src\\main\\scala\\Mux2.scala 17:25 18:10 16:8]
    io_y <= _GEN_0

  module Mux4 :
    input clock : Clock
    input reset : UInt<1>
    input io_a : UInt<1> @[\\src\\main\\scala\\Mux4.scala 8:14]
    input io_b : UInt<1> @[\\src\\main\\scala\\Mux4.scala 8:14]
    input io_c : UInt<1> @[\\src\\main\\scala\\Mux4.scala 8:14]
    input io_d : UInt<1> @[\\src\\main\\scala\\Mux4.scala 8:14]
    input io_sel : UInt<2> @[\\src\\main\\scala\\Mux4.scala 8:14]
    output io_y : UInt<1> @[\\src\\main\\scala\\Mux4.scala 8:14]

    inst mux1 of Mux2 @[\\src\\main\\scala\\Mux4.scala 18:20]
    inst mux2 of Mux2 @[\\src\\main\\scala\\Mux4.scala 23:20]
    inst mux3 of Mux2 @[\\src\\main\\scala\\Mux4.scala 29:20]
    node _mux1_io_sel_T = bits(io_sel, 0, 0) @[\\src\\main\\scala\\Mux4.scala 21:24]
    node _mux2_io_sel_T = bits(io_sel, 0, 0) @[\\src\\main\\scala\\Mux4.scala 26:24]
    node _mux3_io_sel_T = bits(io_sel, 1, 1) @[\\src\\main\\scala\\Mux4.scala 32:24]
    io_y <= mux3.io_y @[\\src\\main\\scala\\Mux4.scala 33:8]
    mux1.clock <= clock
    mux1.reset <= reset
    mux1.io_a <= io_a @[\\src\\main\\scala\\Mux4.scala 19:13]
    mux1.io_b <= io_b @[\\src\\main\\scala\\Mux4.scala 20:13]
    mux1.io_sel <= _mux1_io_sel_T @[\\src\\main\\scala\\Mux4.scala 21:15]
    mux2.clock <= clock
    mux2.reset <= reset
    mux2.io_a <= io_c @[\\src\\main\\scala\\Mux4.scala 24:13]
    mux2.io_b <= io_d @[\\src\\main\\scala\\Mux4.scala 25:13]
    mux2.io_sel <= _mux2_io_sel_T @[\\src\\main\\scala\\Mux4.scala 26:15]
    mux3.clock <= clock
    mux3.reset <= reset
    mux3.io_a <= mux1.io_y @[\\src\\main\\scala\\Mux4.scala 30:13]
    mux3.io_b <= mux2.io_y @[\\src\\main\\scala\\Mux4.scala 31:13]
    mux3.io_sel <= _mux3_io_sel_T @[\\src\\main\\scala\\Mux4.scala 32:15]
