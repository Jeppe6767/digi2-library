FIRRTL version 1.2.0
circuit CountSevenSeg :
  module CountSevenSeg :
    input clock : Clock
    input reset : UInt<1>
    output io : { seg : UInt<7>, an : UInt<4>} @[\\src\\main\\scala\\CountSevenSeg.scala 4:14]

    wire sevSeg : UInt<7> @[\\src\\main\\scala\\CountSevenSeg.scala 9:27]
    sevSeg <= UInt<7>("h7f") @[\\src\\main\\scala\\CountSevenSeg.scala 9:27]
    reg cntReg : UInt<4>, clock with :
      reset => (reset, UInt<4>("h0")) @[\\src\\main\\scala\\CountSevenSeg.scala 12:24]
    reg tickCounterReg : UInt<32>, clock with :
      reset => (reset, UInt<32>("h0")) @[\\src\\main\\scala\\CountSevenSeg.scala 13:32]
    node tick = eq(tickCounterReg, UInt<26>("h2faf07f")) @[\\src\\main\\scala\\CountSevenSeg.scala 14:29]
    node _tickCounterReg_T = add(tickCounterReg, UInt<1>("h1")) @[\\src\\main\\scala\\CountSevenSeg.scala 15:36]
    node _tickCounterReg_T_1 = tail(_tickCounterReg_T, 1) @[\\src\\main\\scala\\CountSevenSeg.scala 15:36]
    tickCounterReg <= _tickCounterReg_T_1 @[\\src\\main\\scala\\CountSevenSeg.scala 15:18]
    when tick : @[\\src\\main\\scala\\CountSevenSeg.scala 16:15]
      tickCounterReg <= UInt<1>("h0") @[\\src\\main\\scala\\CountSevenSeg.scala 17:20]
      node _cntReg_T = add(cntReg, UInt<1>("h1")) @[\\src\\main\\scala\\CountSevenSeg.scala 18:22]
      node _cntReg_T_1 = tail(_cntReg_T, 1) @[\\src\\main\\scala\\CountSevenSeg.scala 18:22]
      cntReg <= _cntReg_T_1 @[\\src\\main\\scala\\CountSevenSeg.scala 18:12]
    node _T = eq(cntReg, UInt<1>("h0")) @[\\src\\main\\scala\\CountSevenSeg.scala 23:17]
    when _T : @[\\src\\main\\scala\\CountSevenSeg.scala 23:26]
      sevSeg <= UInt<6>("h3f") @[\\src\\main\\scala\\CountSevenSeg.scala 24:12]
    else :
      node _T_1 = eq(cntReg, UInt<1>("h1")) @[\\src\\main\\scala\\CountSevenSeg.scala 25:22]
      when _T_1 : @[\\src\\main\\scala\\CountSevenSeg.scala 25:30]
        sevSeg <= UInt<3>("h6") @[\\src\\main\\scala\\CountSevenSeg.scala 26:12]
      else :
        node _T_2 = eq(cntReg, UInt<2>("h2")) @[\\src\\main\\scala\\CountSevenSeg.scala 27:21]
        when _T_2 : @[\\src\\main\\scala\\CountSevenSeg.scala 27:29]
          sevSeg <= UInt<7>("h5b") @[\\src\\main\\scala\\CountSevenSeg.scala 28:12]
        else :
          node _T_3 = eq(cntReg, UInt<2>("h3")) @[\\src\\main\\scala\\CountSevenSeg.scala 29:21]
          when _T_3 : @[\\src\\main\\scala\\CountSevenSeg.scala 29:29]
            sevSeg <= UInt<7>("h4f") @[\\src\\main\\scala\\CountSevenSeg.scala 30:12]
          else :
            node _T_4 = eq(cntReg, UInt<3>("h4")) @[\\src\\main\\scala\\CountSevenSeg.scala 31:21]
            when _T_4 : @[\\src\\main\\scala\\CountSevenSeg.scala 31:29]
              sevSeg <= UInt<7>("h66") @[\\src\\main\\scala\\CountSevenSeg.scala 32:12]
            else :
              node _T_5 = eq(cntReg, UInt<3>("h5")) @[\\src\\main\\scala\\CountSevenSeg.scala 33:21]
              when _T_5 : @[\\src\\main\\scala\\CountSevenSeg.scala 33:29]
                sevSeg <= UInt<7>("h6d") @[\\src\\main\\scala\\CountSevenSeg.scala 34:12]
              else :
                node _T_6 = eq(cntReg, UInt<3>("h6")) @[\\src\\main\\scala\\CountSevenSeg.scala 35:21]
                when _T_6 : @[\\src\\main\\scala\\CountSevenSeg.scala 35:29]
                  sevSeg <= UInt<7>("h7d") @[\\src\\main\\scala\\CountSevenSeg.scala 36:12]
                else :
                  node _T_7 = eq(cntReg, UInt<3>("h7")) @[\\src\\main\\scala\\CountSevenSeg.scala 37:21]
                  when _T_7 : @[\\src\\main\\scala\\CountSevenSeg.scala 37:29]
                    sevSeg <= UInt<3>("h7") @[\\src\\main\\scala\\CountSevenSeg.scala 38:12]
                  else :
                    node _T_8 = eq(cntReg, UInt<4>("h8")) @[\\src\\main\\scala\\CountSevenSeg.scala 39:21]
                    when _T_8 : @[\\src\\main\\scala\\CountSevenSeg.scala 39:29]
                      sevSeg <= UInt<7>("h7f") @[\\src\\main\\scala\\CountSevenSeg.scala 40:12]
                    else :
                      node _T_9 = eq(cntReg, UInt<4>("h9")) @[\\src\\main\\scala\\CountSevenSeg.scala 41:21]
                      when _T_9 : @[\\src\\main\\scala\\CountSevenSeg.scala 41:29]
                        sevSeg <= UInt<7>("h6f") @[\\src\\main\\scala\\CountSevenSeg.scala 42:12]
                      else :
                        node _T_10 = eq(cntReg, UInt<4>("ha")) @[\\src\\main\\scala\\CountSevenSeg.scala 43:21]
                        when _T_10 : @[\\src\\main\\scala\\CountSevenSeg.scala 43:30]
                          sevSeg <= UInt<7>("h77") @[\\src\\main\\scala\\CountSevenSeg.scala 44:12]
                        else :
                          node _T_11 = eq(cntReg, UInt<4>("hb")) @[\\src\\main\\scala\\CountSevenSeg.scala 45:21]
                          when _T_11 : @[\\src\\main\\scala\\CountSevenSeg.scala 45:30]
                            sevSeg <= UInt<7>("h7c") @[\\src\\main\\scala\\CountSevenSeg.scala 46:12]
                          else :
                            node _T_12 = eq(cntReg, UInt<4>("hc")) @[\\src\\main\\scala\\CountSevenSeg.scala 47:21]
                            when _T_12 : @[\\src\\main\\scala\\CountSevenSeg.scala 47:30]
                              sevSeg <= UInt<6>("h39") @[\\src\\main\\scala\\CountSevenSeg.scala 48:12]
                            else :
                              node _T_13 = eq(cntReg, UInt<4>("hd")) @[\\src\\main\\scala\\CountSevenSeg.scala 49:21]
                              when _T_13 : @[\\src\\main\\scala\\CountSevenSeg.scala 49:30]
                                sevSeg <= UInt<7>("h5e") @[\\src\\main\\scala\\CountSevenSeg.scala 50:12]
                              else :
                                node _T_14 = eq(cntReg, UInt<4>("he")) @[\\src\\main\\scala\\CountSevenSeg.scala 51:21]
                                when _T_14 : @[\\src\\main\\scala\\CountSevenSeg.scala 51:30]
                                  sevSeg <= UInt<7>("h79") @[\\src\\main\\scala\\CountSevenSeg.scala 52:12]
                                else :
                                  node _T_15 = eq(cntReg, UInt<4>("hf")) @[\\src\\main\\scala\\CountSevenSeg.scala 53:21]
                                  when _T_15 : @[\\src\\main\\scala\\CountSevenSeg.scala 53:30]
                                    sevSeg <= UInt<7>("h71") @[\\src\\main\\scala\\CountSevenSeg.scala 54:12]
    node _io_seg_T = not(sevSeg) @[\\src\\main\\scala\\CountSevenSeg.scala 62:13]
    io.seg <= _io_seg_T @[\\src\\main\\scala\\CountSevenSeg.scala 62:10]
    io.an <= UInt<4>("he") @[\\src\\main\\scala\\CountSevenSeg.scala 63:9]

