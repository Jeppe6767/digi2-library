import chisel3._

class CountSevenSeg extends Module {
  val io = IO(new Bundle {
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sevSeg = WireDefault("b1111111".U(7.W)) // starter med at slukke displayet

  // *** your code starts here
  val cntReg = RegInit (0.U(4.W))
  val tickCounterReg = RegInit (0.U(32.W)) //
  val tick = tickCounterReg === (50_000_000 - 1).U
  tickCounterReg := tickCounterReg + 1.U
  when (tick) {
    tickCounterReg := 0.U
    cntReg := cntReg + 1.U
  }


  val decoder = Module(new SevenSegDecoder())

  // forbinder tæller til decoder output
  decoder.io.sw := cntReg

  io.seg := decoder.io.seg
  io.an  := decoder.io.an



  // *** your code ends here

  io.seg := sevSeg
  io.an := "b1110".U
}

// generate Verilog
object CountSevenSeg extends App {
  emitVerilog(new CountSevenSeg())
}
