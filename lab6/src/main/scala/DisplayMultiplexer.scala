import chisel3._
import chisel3.util._

class DisplayMultiplexer(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val sum = Input(UInt(8.W))
    val price = Input(UInt(8.W))
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sevSeg = WireDefault("b1111111".U(7.W))
  val select = WireDefault("b0001".U(4.W))

  // *** your code starts here
  val sevSegDec = Module(new SevenSegDecoder())
  sevSegDec.io.sw := 0.U(4.W)

  val tickReg = RegInit(0.U(32.W))
  val counterReg = RegInit(0.U(2.W))
  val tick = tickReg === (100_000 - 1).U
  tickReg := tickReg + 1.U
  when (tick) {
    tickReg := 0.U
    counterReg := counterReg + 1.U
  }

  switch (counterReg) {
    is (0.U) {select := "b0001".U}
    is (1.U) {select := "b0010".U}
    is (2.U) {select := "b0100".U}
    is (3.U) {select := "b1000".U}
  }


  switch (select) {
    is ("b0001".U) {sevSegDec.io.sw := io.price(3,0)}
    is ("b0010".U) {sevSegDec.io.sw := io.price(7,4)}
    is ("b0100".U) {sevSegDec.io.sw := io.sum(3,0)}
    is ("b1000".U) {sevSegDec.io.sw := io.sum(7,4)}
  }
  sevSeg := sevSegDec.io.seg 
  // *** your code ends here

  io.seg := sevSeg
  io.an := ~select
}
