FIRRTL version 1.2.0
circuit Count15 :
  module Count15 :
    input clock : Clock
    input reset : UInt<1>
    output io_dout : UInt<8> @[\\src\\main\\scala\\Count15.scala 4:14]

    reg cntReg : UInt<4>, clock with :
      reset => (UInt<1>("h0"), cntReg) @[\\src\\main\\scala\\Count15.scala 11:24]
    node _cntReg_T = add(cntReg, UInt<1>("h1")) @[\\src\\main\\scala\\Count15.scala 12:20]
    node _cntReg_T_1 = tail(_cntReg_T, 1) @[\\src\\main\\scala\\Count15.scala 12:20]
    node res = UInt<1>("h0") @[\\src\\main\\scala\\Count15.scala 8:17 16:7]
    io_dout <= pad(cntReg, 8) @[\\src\\main\\scala\\Count15.scala 20:11]
    cntReg <= mux(reset, UInt<4>("h0"), _cntReg_T_1) @[\\src\\main\\scala\\Count15.scala 11:{24,24} 12:10]
