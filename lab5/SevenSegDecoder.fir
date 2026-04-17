FIRRTL version 1.2.0
circuit SevenSegDecoder :
  module SevenSegDecoder :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip sw : UInt<4>, seg : UInt<7>, an : UInt<4>} @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]

    wire sevSeg : UInt<7> @[\\src\\main\\scala\\SevenSegDecoder.scala 11:27]
    sevSeg <= UInt<7>("h0") @[\\src\\main\\scala\\SevenSegDecoder.scala 11:27]
    node _T = eq(io.sw, UInt<1>("h0")) @[\\src\\main\\scala\\SevenSegDecoder.scala 14:16]
    when _T : @[\\src\\main\\scala\\SevenSegDecoder.scala 14:25]
      sevSeg <= UInt<6>("h3f") @[\\src\\main\\scala\\SevenSegDecoder.scala 15:12]
    else :
      node _T_1 = eq(io.sw, UInt<1>("h1")) @[\\src\\main\\scala\\SevenSegDecoder.scala 16:21]
      when _T_1 : @[\\src\\main\\scala\\SevenSegDecoder.scala 16:29]
        sevSeg <= UInt<3>("h6") @[\\src\\main\\scala\\SevenSegDecoder.scala 17:12]
      else :
        node _T_2 = eq(io.sw, UInt<2>("h2")) @[\\src\\main\\scala\\SevenSegDecoder.scala 18:20]
        when _T_2 : @[\\src\\main\\scala\\SevenSegDecoder.scala 18:28]
          sevSeg <= UInt<7>("h5b") @[\\src\\main\\scala\\SevenSegDecoder.scala 19:12]
        else :
          node _T_3 = eq(io.sw, UInt<2>("h3")) @[\\src\\main\\scala\\SevenSegDecoder.scala 20:20]
          when _T_3 : @[\\src\\main\\scala\\SevenSegDecoder.scala 20:28]
            sevSeg <= UInt<7>("h4f") @[\\src\\main\\scala\\SevenSegDecoder.scala 21:12]
          else :
            node _T_4 = eq(io.sw, UInt<3>("h4")) @[\\src\\main\\scala\\SevenSegDecoder.scala 22:20]
            when _T_4 : @[\\src\\main\\scala\\SevenSegDecoder.scala 22:28]
              sevSeg <= UInt<7>("h66") @[\\src\\main\\scala\\SevenSegDecoder.scala 23:12]
            else :
              node _T_5 = eq(io.sw, UInt<3>("h5")) @[\\src\\main\\scala\\SevenSegDecoder.scala 24:20]
              when _T_5 : @[\\src\\main\\scala\\SevenSegDecoder.scala 24:28]
                sevSeg <= UInt<7>("h6d") @[\\src\\main\\scala\\SevenSegDecoder.scala 25:12]
              else :
                node _T_6 = eq(io.sw, UInt<3>("h6")) @[\\src\\main\\scala\\SevenSegDecoder.scala 26:20]
                when _T_6 : @[\\src\\main\\scala\\SevenSegDecoder.scala 26:28]
                  sevSeg <= UInt<7>("h7d") @[\\src\\main\\scala\\SevenSegDecoder.scala 27:12]
                else :
                  node _T_7 = eq(io.sw, UInt<3>("h7")) @[\\src\\main\\scala\\SevenSegDecoder.scala 28:20]
                  when _T_7 : @[\\src\\main\\scala\\SevenSegDecoder.scala 28:28]
                    sevSeg <= UInt<3>("h7") @[\\src\\main\\scala\\SevenSegDecoder.scala 29:12]
                  else :
                    node _T_8 = eq(io.sw, UInt<4>("h8")) @[\\src\\main\\scala\\SevenSegDecoder.scala 30:20]
                    when _T_8 : @[\\src\\main\\scala\\SevenSegDecoder.scala 30:28]
                      sevSeg <= UInt<7>("h7f") @[\\src\\main\\scala\\SevenSegDecoder.scala 31:12]
                    else :
                      node _T_9 = eq(io.sw, UInt<4>("h9")) @[\\src\\main\\scala\\SevenSegDecoder.scala 32:20]
                      when _T_9 : @[\\src\\main\\scala\\SevenSegDecoder.scala 32:28]
                        sevSeg <= UInt<7>("h6f") @[\\src\\main\\scala\\SevenSegDecoder.scala 33:12]
                      else :
                        node _T_10 = eq(io.sw, UInt<4>("ha")) @[\\src\\main\\scala\\SevenSegDecoder.scala 34:20]
                        when _T_10 : @[\\src\\main\\scala\\SevenSegDecoder.scala 34:29]
                          sevSeg <= UInt<7>("h77") @[\\src\\main\\scala\\SevenSegDecoder.scala 35:12]
                        else :
                          node _T_11 = eq(io.sw, UInt<4>("hb")) @[\\src\\main\\scala\\SevenSegDecoder.scala 36:20]
                          when _T_11 : @[\\src\\main\\scala\\SevenSegDecoder.scala 36:29]
                            sevSeg <= UInt<7>("h7c") @[\\src\\main\\scala\\SevenSegDecoder.scala 37:12]
                          else :
                            node _T_12 = eq(io.sw, UInt<4>("hc")) @[\\src\\main\\scala\\SevenSegDecoder.scala 38:20]
                            when _T_12 : @[\\src\\main\\scala\\SevenSegDecoder.scala 38:29]
                              sevSeg <= UInt<6>("h39") @[\\src\\main\\scala\\SevenSegDecoder.scala 39:12]
                            else :
                              node _T_13 = eq(io.sw, UInt<4>("hd")) @[\\src\\main\\scala\\SevenSegDecoder.scala 40:20]
                              when _T_13 : @[\\src\\main\\scala\\SevenSegDecoder.scala 40:29]
                                sevSeg <= UInt<7>("h5e") @[\\src\\main\\scala\\SevenSegDecoder.scala 41:12]
                              else :
                                node _T_14 = eq(io.sw, UInt<4>("he")) @[\\src\\main\\scala\\SevenSegDecoder.scala 42:20]
                                when _T_14 : @[\\src\\main\\scala\\SevenSegDecoder.scala 42:29]
                                  sevSeg <= UInt<7>("h79") @[\\src\\main\\scala\\SevenSegDecoder.scala 43:12]
                                else :
                                  node _T_15 = eq(io.sw, UInt<4>("hf")) @[\\src\\main\\scala\\SevenSegDecoder.scala 44:20]
                                  when _T_15 : @[\\src\\main\\scala\\SevenSegDecoder.scala 44:29]
                                    sevSeg <= UInt<7>("h71") @[\\src\\main\\scala\\SevenSegDecoder.scala 45:12]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\SevenSegDecoder.scala 51:13]
    io.seg <= _io_seg_T @[\\src\\main\\scala\\SevenSegDecoder.scala 51:10]
    io.an <= UInt<4>("he") @[\\src\\main\\scala\\SevenSegDecoder.scala 52:9]

