module SevenSegDecoder(
  input  [3:0] io_sw, // @[\\src\\main\\scala\\SevenSegDec.scala 5:14]
  output [6:0] io_seg // @[\\src\\main\\scala\\SevenSegDec.scala 5:14]
);
  wire [6:0] _GEN_0 = io_sw == 4'hf ? 7'h71 : 7'h0; // @[\\src\\main\\scala\\SevenSegDec.scala 44:29 45:12 11:27]
  wire [6:0] _GEN_1 = io_sw == 4'he ? 7'h79 : _GEN_0; // @[\\src\\main\\scala\\SevenSegDec.scala 42:29 43:12]
  wire [6:0] _GEN_2 = io_sw == 4'hd ? 7'h5e : _GEN_1; // @[\\src\\main\\scala\\SevenSegDec.scala 40:29 41:12]
  wire [6:0] _GEN_3 = io_sw == 4'hc ? 7'h39 : _GEN_2; // @[\\src\\main\\scala\\SevenSegDec.scala 38:29 39:12]
  wire [6:0] _GEN_4 = io_sw == 4'hb ? 7'h7c : _GEN_3; // @[\\src\\main\\scala\\SevenSegDec.scala 36:29 37:12]
  wire [6:0] _GEN_5 = io_sw == 4'ha ? 7'h77 : _GEN_4; // @[\\src\\main\\scala\\SevenSegDec.scala 34:29 35:12]
  wire [6:0] _GEN_6 = io_sw == 4'h9 ? 7'h6f : _GEN_5; // @[\\src\\main\\scala\\SevenSegDec.scala 32:28 33:12]
  wire [6:0] _GEN_7 = io_sw == 4'h8 ? 7'h7f : _GEN_6; // @[\\src\\main\\scala\\SevenSegDec.scala 30:28 31:12]
  wire [6:0] _GEN_8 = io_sw == 4'h7 ? 7'h7 : _GEN_7; // @[\\src\\main\\scala\\SevenSegDec.scala 28:28 29:12]
  wire [6:0] _GEN_9 = io_sw == 4'h6 ? 7'h7d : _GEN_8; // @[\\src\\main\\scala\\SevenSegDec.scala 26:28 27:12]
  wire [6:0] _GEN_10 = io_sw == 4'h5 ? 7'h6d : _GEN_9; // @[\\src\\main\\scala\\SevenSegDec.scala 24:28 25:12]
  wire [6:0] _GEN_11 = io_sw == 4'h4 ? 7'h66 : _GEN_10; // @[\\src\\main\\scala\\SevenSegDec.scala 22:28 23:12]
  wire [6:0] _GEN_12 = io_sw == 4'h3 ? 7'h4f : _GEN_11; // @[\\src\\main\\scala\\SevenSegDec.scala 20:28 21:12]
  wire [6:0] _GEN_13 = io_sw == 4'h2 ? 7'h5b : _GEN_12; // @[\\src\\main\\scala\\SevenSegDec.scala 18:28 19:12]
  wire [6:0] _GEN_14 = io_sw == 4'h1 ? 7'h6 : _GEN_13; // @[\\src\\main\\scala\\SevenSegDec.scala 16:29 17:12]
  wire [6:0] sevSeg = io_sw == 4'h0 ? 7'h3f : _GEN_14; // @[\\src\\main\\scala\\SevenSegDec.scala 14:25 15:12]
  assign io_seg = ~sevSeg; // @[\\src\\main\\scala\\SevenSegDec.scala 51:13]
endmodule
module DisplayMultiplexer(
  input        clock,
  input        reset,
  input  [7:0] io_sum, // @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
  input  [7:0] io_price, // @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
  output [6:0] io_seg, // @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
  output [3:0] io_an // @[\\src\\main\\scala\\DisplayMultiplexer.scala 5:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
`endif // RANDOMIZE_REG_INIT
  wire [3:0] sevSegDec_io_sw; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 16:25]
  wire [6:0] sevSegDec_io_seg; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 16:25]
  reg [31:0] tickReg; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:24]
  reg [1:0] counterReg; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:27]
  wire  tick = tickReg == 32'h1869f; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 21:22]
  wire [31:0] _tickReg_T_1 = tickReg + 32'h1; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:22]
  wire [1:0] _counterReg_T_1 = counterReg + 2'h1; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:30]
  wire [3:0] _GEN_2 = 2'h3 == counterReg ? 4'h8 : 4'h1; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 32:22 13:27]
  wire [3:0] _GEN_3 = 2'h2 == counterReg ? 4'h4 : _GEN_2; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 31:22]
  wire [3:0] _GEN_4 = 2'h1 == counterReg ? 4'h2 : _GEN_3; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 30:22]
  wire [3:0] select = 2'h0 == counterReg ? 4'h1 : _GEN_4; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 28:23 29:22]
  wire [3:0] _GEN_6 = 4'h8 == select ? io_sum[7:4] : 4'h0; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 17:19 36:19 40:37]
  wire [3:0] _GEN_7 = 4'h4 == select ? io_sum[3:0] : _GEN_6; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 39:37]
  wire [3:0] _GEN_8 = 4'h2 == select ? io_price[7:4] : _GEN_7; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 38:37]
  SevenSegDecoder sevSegDec ( // @[\\src\\main\\scala\\DisplayMultiplexer.scala 16:25]
    .io_sw(sevSegDec_io_sw),
    .io_seg(sevSegDec_io_seg)
  );
  assign io_seg = sevSegDec_io_seg; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 12:27 42:10]
  assign io_an = ~select; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 46:12]
  assign sevSegDec_io_sw = 4'h1 == select ? io_price[3:0] : _GEN_8; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 36:19 37:37]
  always @(posedge clock) begin
    if (reset) begin // @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:24]
      tickReg <= 32'h0; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 19:24]
    end else if (tick) begin // @[\\src\\main\\scala\\DisplayMultiplexer.scala 23:15]
      tickReg <= 32'h0; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 24:13]
    end else begin
      tickReg <= _tickReg_T_1; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 22:11]
    end
    if (reset) begin // @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:27]
      counterReg <= 2'h0; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 20:27]
    end else if (tick) begin // @[\\src\\main\\scala\\DisplayMultiplexer.scala 23:15]
      counterReg <= _counterReg_T_1; // @[\\src\\main\\scala\\DisplayMultiplexer.scala 25:16]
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
  tickReg = _RAND_0[31:0];
  _RAND_1 = {1{`RANDOM}};
  counterReg = _RAND_1[1:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module Display(
  input         clock,
  input         reset,
  input  [15:0] io_sw, // @[\\src\\main\\scala\\Display.scala 9:14]
  output [6:0]  io_seg, // @[\\src\\main\\scala\\Display.scala 9:14]
  output [3:0]  io_an // @[\\src\\main\\scala\\Display.scala 9:14]
);
  wire  dispMux_clock; // @[\\src\\main\\scala\\Display.scala 15:23]
  wire  dispMux_reset; // @[\\src\\main\\scala\\Display.scala 15:23]
  wire [7:0] dispMux_io_sum; // @[\\src\\main\\scala\\Display.scala 15:23]
  wire [7:0] dispMux_io_price; // @[\\src\\main\\scala\\Display.scala 15:23]
  wire [6:0] dispMux_io_seg; // @[\\src\\main\\scala\\Display.scala 15:23]
  wire [3:0] dispMux_io_an; // @[\\src\\main\\scala\\Display.scala 15:23]
  DisplayMultiplexer dispMux ( // @[\\src\\main\\scala\\Display.scala 15:23]
    .clock(dispMux_clock),
    .reset(dispMux_reset),
    .io_sum(dispMux_io_sum),
    .io_price(dispMux_io_price),
    .io_seg(dispMux_io_seg),
    .io_an(dispMux_io_an)
  );
  assign io_seg = dispMux_io_seg; // @[\\src\\main\\scala\\Display.scala 22:10]
  assign io_an = dispMux_io_an; // @[\\src\\main\\scala\\Display.scala 23:9]
  assign dispMux_clock = clock;
  assign dispMux_reset = reset;
  assign dispMux_io_sum = io_sw[15:8]; // @[\\src\\main\\scala\\Display.scala 19:26]
  assign dispMux_io_price = io_sw[7:0]; // @[\\src\\main\\scala\\Display.scala 18:28]
endmodule
