import chisel3._
import chisel3.util._

class SevenSegDecoder extends Module {
  val io = IO(new Bundle {
    val sw = Input(UInt(4.W))
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sevSeg = WireDefault(0.U(7.W))

  // ***** your code starts here *****
  when  (io.sw === 0.U) {
    sevSeg := "b0111111".U
  } .elsewhen(io.sw === 1.U){
    sevSeg := "b0000110".U
  }.elsewhen(io.sw === 2.U){
    sevSeg := "b1011011".U
  }.elsewhen(io.sw === 3.U){
    sevSeg := "b1001111".U
  }.elsewhen(io.sw === 4.U){
    sevSeg := "b1100110".U
  }.elsewhen(io.sw === 5.U){
    sevSeg := "b1101101".U
  }.elsewhen(io.sw === 6.U){
    sevSeg := "b1111101".U
  }.elsewhen(io.sw === 7.U){
    sevSeg := "b0000111".U
  }.elsewhen(io.sw === 8.U){
    sevSeg := "b1111111".U
  }.elsewhen(io.sw === 9.U){
    sevSeg := "b1101111".U
  }.elsewhen(io.sw === 10.U){
    sevSeg := "b1110111".U
  }.elsewhen(io.sw === 11.U){
    sevSeg := "b1111100".U
  }.elsewhen(io.sw === 12.U){
    sevSeg := "b0111001".U
  }.elsewhen(io.sw === 13.U){
    sevSeg := "b1011110".U
  }.elsewhen(io.sw === 14.U){
    sevSeg := "b1111001".U
  }.elsewhen(io.sw === 15.U){
    sevSeg := "b1110001".U
  }


  // ***** your code ends here *****

  io.seg := ~sevSeg
  io.an := "b1110".U // vælger hvilket ciffer vi arbejder med på boardet. AN3 = 1, AN2 = 1, AN1 = 1, AN = 0(tændt)
}

// generate Verilog
object SevenSegDecoder extends App {
  emitVerilog(new SevenSegDecoder())
}


