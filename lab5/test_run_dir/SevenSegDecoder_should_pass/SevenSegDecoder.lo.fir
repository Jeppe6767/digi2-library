FIRRTL version 1.2.0
circuit SevenSegDecoder :
  module SevenSegDecoder :
    input clock : Clock
    input reset : UInt<1>
    input io_sw : UInt<4> @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]
    output io_seg : UInt<7> @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]
    output io_an : UInt<4> @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]

    node sevSeg = UInt<7>("h0") @[\\src\\main\\scala\\SevenSegDecoder.scala 11:{27,27}]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\SevenSegDecoder.scala 17:13]
    io_seg <= _io_seg_T @[\\src\\main\\scala\\SevenSegDecoder.scala 17:10]
    io_an <= UInt<4>("he") @[\\src\\main\\scala\\SevenSegDecoder.scala 18:9]
