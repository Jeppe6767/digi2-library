FIRRTL version 1.2.0
circuit Count6 :
  module Count6 :
    input clock : Clock
    input reset : UInt<1>
    output io_dout : UInt<8> @[\\src\\main\\scala\\Count6.scala 4:14]

    reg cntReg : UInt<4>, clock with :
      reset => (UInt<1>("h0"), cntReg) @[\\src\\main\\scala\\Count6.scala 12:24]
    node _cntReg_T = add(cntReg, UInt<1>("h1")) @[\\src\\main\\scala\\Count6.scala 13:20]
    node _cntReg_T_1 = tail(_cntReg_T, 1) @[\\src\\main\\scala\\Count6.scala 13:20]
    node _T = eq(cntReg, UInt<3>("h6")) @[\\src\\main\\scala\\Count6.scala 14:16]
    node _GEN_0 = mux(_T, UInt<1>("h0"), _cntReg_T_1) @[\\src\\main\\scala\\Count6.scala 13:10 14:25 15:12]
    node res = UInt<1>("h0") @[\\src\\main\\scala\\Count6.scala 8:17 18:7]
    io_dout <= pad(cntReg, 8) @[\\src\\main\\scala\\Count6.scala 22:11]
    cntReg <= mux(reset, UInt<4>("h0"), _GEN_0) @[\\src\\main\\scala\\Count6.scala 12:{24,24}]
