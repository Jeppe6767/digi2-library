module SevenSegDecoder(
  input        clock,
  input        reset,
  input  [3:0] io_sw, // @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]
  output [6:0] io_seg, // @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]
  output [3:0] io_an // @[\\src\\main\\scala\\SevenSegDecoder.scala 5:14]
);
  wire [6:0] _GEN_0 = io_sw == 4'hf ? 7'h71 : 7'h0; // @[\\src\\main\\scala\\SevenSegDecoder.scala 44:29 45:12 11:27]
  wire [6:0] _GEN_1 = io_sw == 4'he ? 7'h79 : _GEN_0; // @[\\src\\main\\scala\\SevenSegDecoder.scala 42:29 43:12]
  wire [6:0] _GEN_2 = io_sw == 4'hd ? 7'h5e : _GEN_1; // @[\\src\\main\\scala\\SevenSegDecoder.scala 40:29 41:12]
  wire [6:0] _GEN_3 = io_sw == 4'hc ? 7'h39 : _GEN_2; // @[\\src\\main\\scala\\SevenSegDecoder.scala 38:29 39:12]
  wire [6:0] _GEN_4 = io_sw == 4'hb ? 7'h7c : _GEN_3; // @[\\src\\main\\scala\\SevenSegDecoder.scala 36:29 37:12]
  wire [6:0] _GEN_5 = io_sw == 4'ha ? 7'h77 : _GEN_4; // @[\\src\\main\\scala\\SevenSegDecoder.scala 34:29 35:12]
  wire [6:0] _GEN_6 = io_sw == 4'h9 ? 7'h6f : _GEN_5; // @[\\src\\main\\scala\\SevenSegDecoder.scala 32:28 33:12]
  wire [6:0] _GEN_7 = io_sw == 4'h8 ? 7'h7f : _GEN_6; // @[\\src\\main\\scala\\SevenSegDecoder.scala 30:28 31:12]
  wire [6:0] _GEN_8 = io_sw == 4'h7 ? 7'h7 : _GEN_7; // @[\\src\\main\\scala\\SevenSegDecoder.scala 28:28 29:12]
  wire [6:0] _GEN_9 = io_sw == 4'h6 ? 7'h7d : _GEN_8; // @[\\src\\main\\scala\\SevenSegDecoder.scala 26:28 27:12]
  wire [6:0] _GEN_10 = io_sw == 4'h5 ? 7'h6d : _GEN_9; // @[\\src\\main\\scala\\SevenSegDecoder.scala 24:28 25:12]
  wire [6:0] _GEN_11 = io_sw == 4'h4 ? 7'h66 : _GEN_10; // @[\\src\\main\\scala\\SevenSegDecoder.scala 22:28 23:12]
  wire [6:0] _GEN_12 = io_sw == 4'h3 ? 7'h4f : _GEN_11; // @[\\src\\main\\scala\\SevenSegDecoder.scala 20:28 21:12]
  wire [6:0] _GEN_13 = io_sw == 4'h2 ? 7'h5b : _GEN_12; // @[\\src\\main\\scala\\SevenSegDecoder.scala 18:28 19:12]
  wire [6:0] _GEN_14 = io_sw == 4'h1 ? 7'h6 : _GEN_13; // @[\\src\\main\\scala\\SevenSegDecoder.scala 16:29 17:12]
  wire [6:0] sevSeg = io_sw == 4'h0 ? 7'h3f : _GEN_14; // @[\\src\\main\\scala\\SevenSegDecoder.scala 14:25 15:12]
  assign io_seg = ~sevSeg; // @[\\src\\main\\scala\\SevenSegDecoder.scala 51:13]
  assign io_an = 4'he; // @[\\src\\main\\scala\\SevenSegDecoder.scala 52:9]
endmodule
