FIRRTL version 1.2.0
circuit MaxFinder :
  module MaxFinder :
    input clock : Clock
    input reset : UInt<1>
    input io_a : UInt<4> @[\\src\\main\\scala\\MaxFinder.scala 4:14]
    input io_b : UInt<4> @[\\src\\main\\scala\\MaxFinder.scala 4:14]
    input io_c : UInt<4> @[\\src\\main\\scala\\MaxFinder.scala 4:14]
    input io_d : UInt<4> @[\\src\\main\\scala\\MaxFinder.scala 4:14]
    output io_max : UInt<4> @[\\src\\main\\scala\\MaxFinder.scala 4:14]

    node _ab_T = gt(io_a, io_b) @[\\src\\main\\scala\\MaxFinder.scala 19:19]
    node ab = mux(_ab_T, io_a, io_b) @[\\src\\main\\scala\\MaxFinder.scala 19:15]
    node _cd_T = gt(io_c, io_d) @[\\src\\main\\scala\\MaxFinder.scala 20:19]
    node cd = mux(_cd_T, io_c, io_d) @[\\src\\main\\scala\\MaxFinder.scala 20:15]
    node _max_T = gt(ab, cd) @[\\src\\main\\scala\\MaxFinder.scala 21:18]
    node _max_T_1 = mux(_max_T, ab, cd) @[\\src\\main\\scala\\MaxFinder.scala 21:13]
    node max = _max_T_1 @[\\src\\main\\scala\\MaxFinder.scala 16:24 21:7]
    io_max <= max @[\\src\\main\\scala\\MaxFinder.scala 27:10]
