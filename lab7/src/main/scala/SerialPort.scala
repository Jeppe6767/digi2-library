import chisel3._
import chisel3.util._

import chisel.lib.uart._ // bruger UART library ting


/**
  * This is the top level to for the UART output and a test blinking LED.
  */
class SerialPort(frequ: Int) extends Module {
  val io = IO(new Bundle {
    val tx = Output(Bool())
    val led = Output(Bool())
  })
  val uart = Module(new BufferedTx(100_000_000, 115200))
  
  val hello = VecInit('H'.U, 'e'.U, 'l'.U, 'l'.U, 'o'.U, ' '.U, 'W'.U, 'o'.U, 'r'.U, 'l'.U, 'd'.U, '!'.U)

  val Counter = RegInit(0.U(27.W))
  Counter := Counter + 1.U
  val loopCounter = RegInit(0.U(4.W))


  uart.io.channel.valid := false.B
  uart.io.channel.bits := 0.U

  when (Counter === (1 << 25).U) {

    when (uart.io.channel.ready) {
      uart.io.channel.valid := true.B
      uart.io.channel.bits := hello(loopCounter)

      loopCounter := loopCounter + 1.U

      when (loopCounter === 11.U) {
        loopCounter := 0.U
   }}

  }




  io.tx := uart.io.txd
  io.led := Counter(26) 
}


// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}