FIRRTL version 1.2.0
circuit Display :
  module SevenSegDecoder :
    input clock : Clock
    input reset : UInt<1>
    input io_sw : UInt<4> @[\\src\\main\\scala\\SevenSegDec.scala 5:14]
    output io_seg : UInt<7> @[\\src\\main\\scala\\SevenSegDec.scala 5:14]
    output io_an : UInt<4> @[\\src\\main\\scala\\SevenSegDec.scala 5:14]

    node _T = eq(io_sw, UInt<1>("h0")) @[\\src\\main\\scala\\SevenSegDec.scala 14:16]
    node _T_1 = eq(io_sw, UInt<1>("h1")) @[\\src\\main\\scala\\SevenSegDec.scala 16:21]
    node _T_2 = eq(io_sw, UInt<2>("h2")) @[\\src\\main\\scala\\SevenSegDec.scala 18:20]
    node _T_3 = eq(io_sw, UInt<2>("h3")) @[\\src\\main\\scala\\SevenSegDec.scala 20:20]
    node _T_4 = eq(io_sw, UInt<3>("h4")) @[\\src\\main\\scala\\SevenSegDec.scala 22:20]
    node _T_5 = eq(io_sw, UInt<3>("h5")) @[\\src\\main\\scala\\SevenSegDec.scala 24:20]
    node _T_6 = eq(io_sw, UInt<3>("h6")) @[\\src\\main\\scala\\SevenSegDec.scala 26:20]
    node _T_7 = eq(io_sw, UInt<3>("h7")) @[\\src\\main\\scala\\SevenSegDec.scala 28:20]
    node _T_8 = eq(io_sw, UInt<4>("h8")) @[\\src\\main\\scala\\SevenSegDec.scala 30:20]
    node _T_9 = eq(io_sw, UInt<4>("h9")) @[\\src\\main\\scala\\SevenSegDec.scala 32:20]
    node _T_10 = eq(io_sw, UInt<4>("ha")) @[\\src\\main\\scala\\SevenSegDec.scala 34:20]
    node _T_11 = eq(io_sw, UInt<4>("hb")) @[\\src\\main\\scala\\SevenSegDec.scala 36:20]
    node _T_12 = eq(io_sw, UInt<4>("hc")) @[\\src\\main\\scala\\SevenSegDec.scala 38:20]
    node _T_13 = eq(io_sw, UInt<4>("hd")) @[\\src\\main\\scala\\SevenSegDec.scala 40:20]
    node _T_14 = eq(io_sw, UInt<4>("he")) @[\\src\\main\\scala\\SevenSegDec.scala 42:20]
    node _T_15 = eq(io_sw, UInt<4>("hf")) @[\\src\\main\\scala\\SevenSegDec.scala 44:20]
    node _GEN_0 = mux(_T_15, UInt<7>("h71"), UInt<7>("h0")) @[\\src\\main\\scala\\SevenSegDec.scala 44:29 45:12 11:27]
    node _GEN_1 = mux(_T_14, UInt<7>("h79"), _GEN_0) @[\\src\\main\\scala\\SevenSegDec.scala 42:29 43:12]
    node _GEN_2 = mux(_T_13, UInt<7>("h5e"), _GEN_1) @[\\src\\main\\scala\\SevenSegDec.scala 40:29 41:12]
    node _GEN_3 = mux(_T_12, UInt<6>("h39"), _GEN_2) @[\\src\\main\\scala\\SevenSegDec.scala 38:29 39:12]
    node _GEN_4 = mux(_T_11, UInt<7>("h7c"), _GEN_3) @[\\src\\main\\scala\\SevenSegDec.scala 36:29 37:12]
    node _GEN_5 = mux(_T_10, UInt<7>("h77"), _GEN_4) @[\\src\\main\\scala\\SevenSegDec.scala 34:29 35:12]
    node _GEN_6 = mux(_T_9, UInt<7>("h6f"), _GEN_5) @[\\src\\main\\scala\\SevenSegDec.scala 32:28 33:12]
    node _GEN_7 = mux(_T_8, UInt<7>("h7f"), _GEN_6) @[\\src\\main\\scala\\SevenSegDec.scala 30:28 31:12]
    node _GEN_8 = mux(_T_7, UInt<3>("h7"), _GEN_7) @[\\src\\main\\scala\\SevenSegDec.scala 28:28 29:12]
    node _GEN_9 = mux(_T_6, UInt<7>("h7d"), _GEN_8) @[\\src\\main\\scala\\SevenSegDec.scala 26:28 27:12]
    node _GEN_10 = mux(_T_5, UInt<7>("h6d"), _GEN_9) @[\\src\\main\\scala\\SevenSegDec.scala 24:28 25:12]
    node _GEN_11 = mux(_T_4, UInt<7>("h66"), _GEN_10) @[\\src\\main\\scala\\SevenSegDec.scala 22:28 23:12]
    node _GEN_12 = mux(_T_3, UInt<7>("h4f"), _GEN_11) @[\\src\\main\\scala\\SevenSegDec.scala 20:28 21:12]
    node _GEN_13 = mux(_T_2, UInt<7>("h5b"), _GEN_12) @[\\src\\main\\scala\\SevenSegDec.scala 18:28 19:12]
    node _GEN_14 = mux(_T_1, UInt<3>("h6"), _GEN_13) @[\\src\\main\\scala\\SevenSegDec.scala 16:29 17:12]
    node _GEN_15 = mux(_T, UInt<6>("h3f"), _GEN_14) @[\\src\\main\\scala\\SevenSegDec.scala 14:25 15:12]
    node sevSeg = _GEN_15 @[\\src\\main\\scala\\SevenSegDec.scala 11:27]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\SevenSegDec.scala 51:13]
    io_seg <= _io_seg_T @[\\src\\main\\scala\\SevenSegDec.scala 51:10]
    io_an <= UInt<4>("he") @[\\src\\main\\scala\\SevenSegDec.scala 52:9]

  module DisplayMultiplexer :
    input clock : Clock
    input reset : UInt<1>
    input io_sum : UInt<8> @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
    input io_price : UInt<8> @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
    output io_seg : UInt<7> @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
    output io_an : UInt<4> @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]

    inst sevSegDec of SevenSegDecoder @[\\src\\main\\scala\\DisplayMultiplexer.scala 16:25]
    reg tickReg : UInt<32>, clock with :
      reset => (UInt<1>("h0"), tickReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:24]
    reg counterReg : UInt<2>, clock with :
      reset => (UInt<1>("h0"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:27]
    node tick = eq(tickReg, UInt<17>("h1869f")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 21:22]
    node _tickReg_T = add(tickReg, UInt<1>("h1")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:22]
    node _tickReg_T_1 = tail(_tickReg_T, 1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:22]
    node _counterReg_T = add(counterReg, UInt<1>("h1")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:30]
    node _counterReg_T_1 = tail(_counterReg_T, 1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:30]
    node _GEN_0 = mux(tick, UInt<1>("h0"), _tickReg_T_1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:11 23:15 24:13]
    node _GEN_1 = mux(tick, _counterReg_T_1, counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 23:15 25:16 20:27]
    node _T = eq(UInt<1>("h0"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
    node _T_1 = eq(UInt<1>("h1"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
    node _T_2 = eq(UInt<2>("h2"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
    node _T_3 = eq(UInt<2>("h3"), counterReg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23]
    node _GEN_2 = mux(_T_3, UInt<4>("h8"), UInt<4>("h1")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 32:22 13:27]
    node _GEN_3 = mux(_T_2, UInt<3>("h4"), _GEN_2) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 31:22]
    node _GEN_4 = mux(_T_1, UInt<2>("h2"), _GEN_3) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 30:22]
    node _GEN_5 = mux(_T, UInt<1>("h1"), _GEN_4) @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 29:22]
    node select = _GEN_5 @[\\src\\main\\scala\\DisplayMultiplexer.scala 13:27]
    node _T_4 = eq(UInt<1>("h1"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
    node _sevSegDec_io_sw_T = bits(io_sum, 3, 0) @[\\src\\main\\scala\\DisplayMultiplexer.scala 37:46]
    node _T_5 = eq(UInt<2>("h2"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
    node _sevSegDec_io_sw_T_1 = bits(io_sum, 7, 4) @[\\src\\main\\scala\\DisplayMultiplexer.scala 38:46]
    node _T_6 = eq(UInt<3>("h4"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
    node _sevSegDec_io_sw_T_2 = bits(io_price, 3, 0) @[\\src\\main\\scala\\DisplayMultiplexer.scala 39:48]
    node _T_7 = eq(UInt<4>("h8"), select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19]
    node _sevSegDec_io_sw_T_3 = bits(io_price, 7, 4) @[\\src\\main\\scala\\DisplayMultiplexer.scala 40:48]
    node _GEN_6 = mux(_T_7, _sevSegDec_io_sw_T_3, UInt<1>("h0")) @[\\src\\main\\scala\\DisplayMultiplexer.scala 17:19 36:19 40:37]
    node _GEN_7 = mux(_T_6, _sevSegDec_io_sw_T_2, _GEN_6) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 39:37]
    node _GEN_8 = mux(_T_5, _sevSegDec_io_sw_T_1, _GEN_7) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 38:37]
    node _GEN_9 = mux(_T_4, _sevSegDec_io_sw_T, _GEN_8) @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 37:37]
    node sevSeg = UInt<7>("h7f") @[\\src\\main\\scala\\DisplayMultiplexer.scala 12:{27,27}]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\DisplayMultiplexer.scala 45:13]
    node _io_an_T = not(select) @[\\src\\main\\scala\\DisplayMultiplexer.scala 46:12]
    io_seg <= _io_seg_T @[\\src\\main\\scala\\DisplayMultiplexer.scala 45:10]
    io_an <= _io_an_T @[\\src\\main\\scala\\DisplayMultiplexer.scala 46:9]
    sevSegDec.clock <= clock
    sevSegDec.reset <= reset
    sevSegDec.io_sw <= _GEN_9
    tickReg <= mux(reset, UInt<32>("h0"), _GEN_0) @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:{24,24}]
    counterReg <= mux(reset, UInt<2>("h0"), _GEN_1) @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:{27,27}]

  module Display :
    input clock : Clock
    input reset : UInt<1>
    input io_sw : UInt<16> @[\\src\\main\\scala\\Display.scala 9:14]
    output io_seg : UInt<7> @[\\src\\main\\scala\\Display.scala 9:14]
    output io_an : UInt<4> @[\\src\\main\\scala\\Display.scala 9:14]

    inst dispMux of DisplayMultiplexer @[\\src\\main\\scala\\Display.scala 15:23]
    node _dispMux_io_price_T = bits(io_sw, 7, 0) @[\\src\\main\\scala\\Display.scala 18:28]
    node _dispMux_io_sum_T = bits(io_sw, 15, 8) @[\\src\\main\\scala\\Display.scala 19:26]
    io_seg <= dispMux.io_seg @[\\src\\main\\scala\\Display.scala 22:10]
    io_an <= dispMux.io_an @[\\src\\main\\scala\\Display.scala 23:9]
    dispMux.clock <= clock
    dispMux.reset <= reset
    dispMux.io_sum <= _dispMux_io_sum_T @[\\src\\main\\scala\\Display.scala 19:18]
    dispMux.io_price <= _dispMux_io_price_T @[\\src\\main\\scala\\Display.scala 18:20]
