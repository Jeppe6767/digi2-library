FIRRTL version 1.2.0
circuit Delay :
  module Delay :
    input clock : Clock
    input reset : UInt<1>
    input io_din : UInt<8> @[\\src\\main\\scala\\Delay.scala 4:14]
    output io_dout : UInt<8> @[\\src\\main\\scala\\Delay.scala 4:14]

    reg reg1 : UInt<8>, clock with :
      reset => (UInt<1>("h0"), reg1) @[\\src\\main\\scala\\Delay.scala 12:22]
    reg reg2 : UInt<8>, clock with :
      reset => (UInt<1>("h0"), reg2) @[\\src\\main\\scala\\Delay.scala 14:22]
    node res = io_dout @[\\src\\main\\scala\\Delay.scala 9:17 21:7]
    io_dout <= reg2 @[\\src\\main\\scala\\Delay.scala 20:11]
    reg1 <= mux(reset, UInt<8>("h0"), io_din) @[\\src\\main\\scala\\Delay.scala 12:{22,22} 13:8]
    reg2 <= mux(reset, UInt<8>("h0"), reg1) @[\\src\\main\\scala\\Delay.scala 14:{22,22} 15:8]
