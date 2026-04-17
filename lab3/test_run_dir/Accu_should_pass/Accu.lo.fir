FIRRTL version 1.2.0
circuit Accu :
  module Accu :
    input clock : Clock
    input reset : UInt<1>
    input io_din : UInt<8> @[\\src\\main\\scala\\Accu.scala 4:14]
    input io_setZero : UInt<1> @[\\src\\main\\scala\\Accu.scala 4:14]
    output io_dout : UInt<8> @[\\src\\main\\scala\\Accu.scala 4:14]

    reg cntReg : UInt<8>, clock with :
      reset => (UInt<1>("h0"), cntReg) @[\\src\\main\\scala\\Accu.scala 13:24]
    node _T = eq(io_setZero, UInt<1>("h1")) @[\\src\\main\\scala\\Accu.scala 14:20]
    node _cntReg_T = add(cntReg, io_din) @[\\src\\main\\scala\\Accu.scala 17:35]
    node _cntReg_T_1 = tail(_cntReg_T, 1) @[\\src\\main\\scala\\Accu.scala 17:35]
    node _GEN_0 = mux(_T, UInt<1>("h0"), _cntReg_T_1) @[\\src\\main\\scala\\Accu.scala 14:32 15:12 17:25]
    node res = UInt<1>("h0") @[\\src\\main\\scala\\Accu.scala 10:17 22:7]
    io_dout <= cntReg @[\\src\\main\\scala\\Accu.scala 26:11]
    cntReg <= mux(reset, UInt<8>("h0"), _GEN_0) @[\\src\\main\\scala\\Accu.scala 13:{24,24}]
