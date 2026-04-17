FIRRTL version 1.2.0
circuit Display :
  module SevenSegDecoder :
    input clock : Clock
    input reset : Reset
    output io : { flip sw : UInt<4>, seg : UInt<7>, an : UInt<4>} @[\\src\\main\\scala\\SevenSegDec.scala 5:14]

    wire sevSeg : UInt<7> @[\\src\\main\\scala\\SevenSegDec.scala 11:27]
    sevSeg <= UInt<7>("h0") @[\\src\\main\\scala\\SevenSegDec.scala 11:27]
    node _T = eq(io.sw, UInt<1>("h0")) @[\\src\\main\\scala\\SevenSegDec.scala 14:16]
    when _T : @[\\src\\main\\scala\\SevenSegDec.scala 14:25]
      sevSeg <= UInt<6>("h3f") @[\\src\\main\\scala\\SevenSegDec.scala 15:12]
    else :
      node _T_1 = eq(io.sw, UInt<1>("h1")) @[\\src\\main\\scala\\SevenSegDec.scala 16:21]
      when _T_1 : @[\\src\\main\\scala\\SevenSegDec.scala 16:29]
        sevSeg <= UInt<3>("h6") @[\\src\\main\\scala\\SevenSegDec.scala 17:12]
      else :
        node _T_2 = eq(io.sw, UInt<2>("h2")) @[\\src\\main\\scala\\SevenSegDec.scala 18:20]
        when _T_2 : @[\\src\\main\\scala\\SevenSegDec.scala 18:28]
          sevSeg <= UInt<7>("h5b") @[\\src\\main\\scala\\SevenSegDec.scala 19:12]
        else :
          node _T_3 = eq(io.sw, UInt<2>("h3")) @[\\src\\main\\scala\\SevenSegDec.scala 20:20]
          when _T_3 : @[\\src\\main\\scala\\SevenSegDec.scala 20:28]
            sevSeg <= UInt<7>("h4f") @[\\src\\main\\scala\\SevenSegDec.scala 21:12]
          else :
            node _T_4 = eq(io.sw, UInt<3>("h4")) @[\\src\\main\\scala\\SevenSegDec.scala 22:20]
            when _T_4 : @[\\src\\main\\scala\\SevenSegDec.scala 22:28]
              sevSeg <= UInt<7>("h66") @[\\src\\main\\scala\\SevenSegDec.scala 23:12]
            else :
              node _T_5 = eq(io.sw, UInt<3>("h5")) @[\\src\\main\\scala\\SevenSegDec.scala 24:20]
              when _T_5 : @[\\src\\main\\scala\\SevenSegDec.scala 24:28]
                sevSeg <= UInt<7>("h6d") @[\\src\\main\\scala\\SevenSegDec.scala 25:12]
              else :
                node _T_6 = eq(io.sw, UInt<3>("h6")) @[\\src\\main\\scala\\SevenSegDec.scala 26:20]
                when _T_6 : @[\\src\\main\\scala\\SevenSegDec.scala 26:28]
                  sevSeg <= UInt<7>("h7d") @[\\src\\main\\scala\\SevenSegDec.scala 27:12]
                else :
                  node _T_7 = eq(io.sw, UInt<3>("h7")) @[\\src\\main\\scala\\SevenSegDec.scala 28:20]
                  when _T_7 : @[\\src\\main\\scala\\SevenSegDec.scala 28:28]
                    sevSeg <= UInt<3>("h7") @[\\src\\main\\scala\\SevenSegDec.scala 29:12]
                  else :
                    node _T_8 = eq(io.sw, UInt<4>("h8")) @[\\src\\main\\scala\\SevenSegDec.scala 30:20]
                    when _T_8 : @[\\src\\main\\scala\\SevenSegDec.scala 30:28]
                      sevSeg <= UInt<7>("h7f") @[\\src\\main\\scala\\SevenSegDec.scala 31:12]
                    else :
                      node _T_9 = eq(io.sw, UInt<4>("h9")) @[\\src\\main\\scala\\SevenSegDec.scala 32:20]
                      when _T_9 : @[\\src\\main\\scala\\SevenSegDec.scala 32:28]
                        sevSeg <= UInt<7>("h6f") @[\\src\\main\\scala\\SevenSegDec.scala 33:12]
                      else :
                        node _T_10 = eq(io.sw, UInt<4>("ha")) @[\\src\\main\\scala\\SevenSegDec.scala 34:20]
                        when _T_10 : @[\\src\\main\\scala\\SevenSegDec.scala 34:29]
                          sevSeg <= UInt<7>("h77") @[\\src\\main\\scala\\SevenSegDec.scala 35:12]
                        else :
                          node _T_11 = eq(io.sw, UInt<4>("hb")) @[\\src\\main\\scala\\SevenSegDec.scala 36:20]
                          when _T_11 : @[\\src\\main\\scala\\SevenSegDec.scala 36:29]
                            sevSeg <= UInt<7>("h7c") @[\\src\\main\\scala\\SevenSegDec.scala 37:12]
                          else :
                            node _T_12 = eq(io.sw, UInt<4>("hc")) @[\\src\\main\\scala\\SevenSegDec.scala 38:20]
                            when _T_12 : @[\\src\\main\\scala\\SevenSegDec.scala 38:29]
                              sevSeg <= UInt<6>("h39") @[\\src\\main\\scala\\SevenSegDec.scala 39:12]
                            else :
                              node _T_13 = eq(io.sw, UInt<4>("hd")) @[\\src\\main\\scala\\SevenSegDec.scala 40:20]
                              when _T_13 : @[\\src\\main\\scala\\SevenSegDec.scala 40:29]
                                sevSeg <= UInt<7>("h5e") @[\\src\\main\\scala\\SevenSegDec.scala 41:12]
                              else :
                                node _T_14 = eq(io.sw, UInt<4>("he")) @[\\src\\main\\scala\\SevenSegDec.scala 42:20]
                                when _T_14 : @[\\src\\main\\scala\\SevenSegDec.scala 42:29]
                                  sevSeg <= UInt<7>("h79") @[\\src\\main\\scala\\SevenSegDec.scala 43:12]
                                else :
                                  node _T_15 = eq(io.sw, UInt<4>("hf")) @[\\src\\main\\scala\\SevenSegDec.scala 44:20]
                                  when _T_15 : @[\\src\\main\\scala\\SevenSegDec.scala 44:29]
                                    sevSeg <= UInt<7>("h71") @[\\src\\main\\scala\\SevenSegDec.scala 45:12]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\SevenSegDec.scala 51:13]
    io.seg <= _io_seg_T @[\\src\\main\\scala\\SevenSegDec.scala 51:10]
    io.an <= UInt<4>("he") @[\\src\\main\\scala\\SevenSegDec.scala 52:9]

  module DisplayMultiplexer :
    input clock : Clock
    input reset : Reset
    output io : { flip sum : UInt<8>, flip price : UInt<8>, seg : UInt<7>, an : UInt<4>} @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]

    wire sevSeg : UInt<7> @[\\src\\main\\scala\\DisplayMultiplexer.scala 12:27]
    sevSeg <= UInt<7>("h7f") @[\\src\\main\\scala\\DisplayMultiplexer.scala 12:27]
    wire select : UInt<4> @[\\src\\main\\scala\\DisplayMultiplexer.scala 13:27]
    select <= UInt<4>("h1") @[\\src\\main\\scala\\DisplayMultiplexer.scala 13:27]
    inst sevSegDec of SevenSegDecoder @[\\src\\main\\scala\\DisplayMultiplexer.scala 16:25]
    sevSegDec.clock <= clock
    sevSegDec.reset <= reset
    sevSegDec.io.sw <= UInt<4>("h0") @[\\src\\main\\scala\\DisplayMultiplexer.scala 17:19]
    reg tickReg : UInt<32>, clock with :
      reset => (reset, UInt<32>("h0")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:24]
    reg counterReg : UInt<2>, clock with :
      reset => (reset, UInt<2>("h0")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:27]
    node tick = eq(tickReg, UInt<17>("h1869f")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 21:22]
    node _tickReg_T = add(tickReg, UInt<1>("h1")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:22]
    node _tickReg_T_1 = tail(_tickReg_T, 1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:22]
    tickReg <= _tickReg_T_1 @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:11]
    when tick : @[\\src\\main\\scala\\DisplayMultiplexer.scala 23:15]
      tickReg <= UInt<1>("h0") @[\\src\\main\\scala\\DisplayMultiplexer.scala 24:13]
      node _counterReg_T = add(counterReg, UInt<1>("h1")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:30]
      node _counterReg_T_1 = tail(_counterReg_T, 1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:30]
      counterReg <= _counterReg_T_1 @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:16]
    node _T = eq(UInt<1>("h0"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
    when _T : @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
      select <= UInt<1>("h1") @[\\src\\main\\scala\\DisplayMultiplexer.scala 29:22]
    else :
      node _T_1 = eq(UInt<1>("h1"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
      when _T_1 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
        select <= UInt<2>("h2") @[\\src\\main\\scala\\DisplayMultiplexer.scala 30:22]
      else :
        node _T_2 = eq(UInt<2>("h2"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
        when _T_2 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
          select <= UInt<3>("h4") @[\\src\\main\\scala\\DisplayMultiplexer.scala 31:22]
        else :
          node _T_3 = eq(UInt<2>("h3"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
          when _T_3 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
            select <= UInt<4>("h8") @[\\src\\main\\scala\\DisplayMultiplexer.scala 32:22]
    node _T_4 = eq(UInt<1>("h1"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
    when _T_4 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
      node _sevSegDec_io_sw_T = bits(io.price, 3, 0) @[\\src\\main\\scala\\DisplayMultiplexer.scala 37:48]
      sevSegDec.io.sw <= _sevSegDec_io_sw_T @[\\src\\main\\scala\\DisplayMultiplexer.scala 37:37]
    else :
      node _T_5 = eq(UInt<2>("h2"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
      when _T_5 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
        node _sevSegDec_io_sw_T_1 = bits(io.price, 7, 4) @[\\src\\main\\scala\\DisplayMultiplexer.scala 38:48]
        sevSegDec.io.sw <= _sevSegDec_io_sw_T_1 @[\\src\\main\\scala\\DisplayMultiplexer.scala 38:37]
      else :
        node _T_6 = eq(UInt<3>("h4"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
        when _T_6 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
          node _sevSegDec_io_sw_T_2 = bits(io.sum, 3, 0) @[\\src\\main\\scala\\DisplayMultiplexer.scala 39:46]
          sevSegDec.io.sw <= _sevSegDec_io_sw_T_2 @[\\src\\main\\scala\\DisplayMultiplexer.scala 39:37]
        else :
          node _T_7 = eq(UInt<4>("h8"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
          when _T_7 : @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
            node _sevSegDec_io_sw_T_3 = bits(io.sum, 7, 4) @[\\src\\main\\scala\\DisplayMultiplexer.scala 40:46]
            sevSegDec.io.sw <= _sevSegDec_io_sw_T_3 @[\\src\\main\\scala\\DisplayMultiplexer.scala 40:37]
    sevSeg <= sevSegDec.io.seg @[\\src\\main\\scala\\DisplayMultiplexer.scala 42:10]
    io.seg <= sevSeg @[\\src\\main\\scala\\DisplayMultiplexer.scala 45:10]
    node _io_an_T = not(select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 46:12]
    io.an <= _io_an_T @[\\src\\main\\scala\\DisplayMultiplexer.scala 46:9]

  module Display :
    input clock : Clock
    input reset : UInt<1>
    output io : { flip sw : UInt<16>, seg : UInt<7>, an : UInt<4>} @[\\src\\main\\scala\\Display.scala 9:14]

    inst dispMux of DisplayMultiplexer @[\\src\\main\\scala\\Display.scala 15:23]
    dispMux.clock <= clock
    dispMux.reset <= reset
    node _dispMux_io_price_T = bits(io.sw, 7, 0) @[\\src\\main\\scala\\Display.scala 18:28]
    dispMux.io.price <= _dispMux_io_price_T @[\\src\\main\\scala\\Display.scala 18:20]
    node _dispMux_io_sum_T = bits(io.sw, 15, 8) @[\\src\\main\\scala\\Display.scala 19:26]
    dispMux.io.sum <= _dispMux_io_sum_T @[\\src\\main\\scala\\Display.scala 19:18]
    io.seg <= dispMux.io.seg @[\\src\\main\\scala\\Display.scala 22:10]
    io.an <= dispMux.io.an @[\\src\\main\\scala\\Display.scala 23:9]

