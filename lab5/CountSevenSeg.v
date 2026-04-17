module CountSevenSeg(
  input        clock,
  input        reset,
  output [6:0] io_seg, // @[\\src\\main\\scala\\CountSevenSeg.scala 4:14]
  output [3:0] io_an // @[\\src\\main\\scala\\CountSevenSeg.scala 4:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  reg [3:0] cntReg; // @[\\src\\main\\scala\\CountSevenSeg.scala 12:24]
  reg [31:0] tickCounterReg; // @[\\src\\main\\scala\\CountSevenSeg.scala 13:32]
  wire  tick = tickCounterReg == 32'h2faf07f; // @[\\src\\main\\scala\\CountSevenSeg.scala 14:29]
  wire [31:0] _tickCounterReg_T_1 = tickCounterReg + 32'h1; // @[\\src\\main\\scala\\CountSevenSeg.scala 15:36]
  wire [3:0] _cntReg_T_1 = cntReg + 4'h1; // @[\\src\\main\\scala\\CountSevenSeg.scala 18:22]
  wire [6:0] _GEN_2 = cntReg == 4'hf ? 7'h71 : 7'h7f; // @[\\src\\main\\scala\\CountSevenSeg.scala 53:30 54:12 9:27]
  wire [6:0] _GEN_3 = cntReg == 4'he ? 7'h79 : _GEN_2; // @[\\src\\main\\scala\\CountSevenSeg.scala 51:30 52:12]
  wire [6:0] _GEN_4 = cntReg == 4'hd ? 7'h5e : _GEN_3; // @[\\src\\main\\scala\\CountSevenSeg.scala 49:30 50:12]
  wire [6:0] _GEN_5 = cntReg == 4'hc ? 7'h39 : _GEN_4; // @[\\src\\main\\scala\\CountSevenSeg.scala 47:30 48:12]
  wire [6:0] _GEN_6 = cntReg == 4'hb ? 7'h7c : _GEN_5; // @[\\src\\main\\scala\\CountSevenSeg.scala 45:30 46:12]
  wire [6:0] _GEN_7 = cntReg == 4'ha ? 7'h77 : _GEN_6; // @[\\src\\main\\scala\\CountSevenSeg.scala 43:30 44:12]
  wire [6:0] _GEN_8 = cntReg == 4'h9 ? 7'h6f : _GEN_7; // @[\\src\\main\\scala\\CountSevenSeg.scala 41:29 42:12]
  wire [6:0] _GEN_9 = cntReg == 4'h8 ? 7'h7f : _GEN_8; // @[\\src\\main\\scala\\CountSevenSeg.scala 39:29 40:12]
  wire [6:0] _GEN_10 = cntReg == 4'h7 ? 7'h7 : _GEN_9; // @[\\src\\main\\scala\\CountSevenSeg.scala 37:29 38:12]
  wire [6:0] _GEN_11 = cntReg == 4'h6 ? 7'h7d : _GEN_10; // @[\\src\\main\\scala\\CountSevenSeg.scala 35:29 36:12]
  wire [6:0] _GEN_12 = cntReg == 4'h5 ? 7'h6d : _GEN_11; // @[\\src\\main\\scala\\CountSevenSeg.scala 33:29 34:12]
  wire [6:0] _GEN_13 = cntReg == 4'h4 ? 7'h66 : _GEN_12; // @[\\src\\main\\scala\\CountSevenSeg.scala 31:29 32:12]
  wire [6:0] _GEN_14 = cntReg == 4'h3 ? 7'h4f : _GEN_13; // @[\\src\\main\\scala\\CountSevenSeg.scala 29:29 30:12]
  wire [6:0] _GEN_15 = cntReg == 4'h2 ? 7'h5b : _GEN_14; // @[\\src\\main\\scala\\CountSevenSeg.scala 27:29 28:12]
  wire [6:0] _GEN_16 = cntReg == 4'h1 ? 7'h6 : _GEN_15; // @[\\src\\main\\scala\\CountSevenSeg.scala 25:30 26:12]
  wire [6:0] sevSeg = cntReg == 4'h0 ? 7'h3f : _GEN_16; // @[\\src\\main\\scala\\CountSevenSeg.scala 23:26 24:12]
  assign io_seg = ~sevSeg; // @[\\src\\main\\scala\\CountSevenSeg.scala 62:13]
  assign io_an = 4'he; // @[\\src\\main\\scala\\CountSevenSeg.scala 63:9]
  always @(posedge clock) begin
    if (reset) begin // @[\\src\\main\\scala\\CountSevenSeg.scala 12:24]
      cntReg <= 4'h0; // @[\\src\\main\\scala\\CountSevenSeg.scala 12:24]
    end else if (tick) begin // @[\\src\\main\\scala\\CountSevenSeg.scala 16:15]
      cntReg <= _cntReg_T_1; // @[\\src\\main\\scala\\CountSevenSeg.scala 18:12]
    end
    if (reset) begin // @[\\src\\main\\scala\\CountSevenSeg.scala 13:32]
      tickCounterReg <= 32'h0; // @[\\src\\main\\scala\\CountSevenSeg.scala 13:32]
    end else if (tick) begin // @[\\src\\main\\scala\\CountSevenSeg.scala 16:15]
      tickCounterReg <= 32'h0; // @[\\src\\main\\scala\\CountSevenSeg.scala 17:20]
    end else begin
      tickCounterReg <= _tickCounterReg_T_1; // @[\\src\\main\\scala\\CountSevenSeg.scala 15:18]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  cntReg = _RAND_0[3:0];
  _RAND_1 = {1{`RANDOM}};
  tickCounterReg = _RAND_1[31:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
