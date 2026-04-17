error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:uart.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/chisel/lib/uart.
	 -chisel3/util/chisel/lib/uart.
	 -chisel/lib/uart/chisel/lib/uart.
	 -chisel/lib/uart.
	 -scala/Predef.chisel.lib.uart.
offset: 60
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
text:
```scala
import chisel3._
import chisel3.util._

import chisel.lib.ua@@rt._ // bruger UART library ting


/**
  * This is the top level to for the UART output and a test blinking LED.
  */
class SerialPort(frequ: Int) extends Module {
  val io = IO(new Bundle {
    val tx = Output(Bool())
    val led = Output(Bool())
  })
  val uart = Module(new BufferedTx(100_000_000, 115200))
  


  val counterReg = RegInit(0.U(2.W))
  counterReg := counterReg + 1.U

  uart.io.channel.valid := true.B
  uart.io.channel.bits := '0'.U

  // when (counterReg === 0.U) {
  // uart.io.channel.valid := true.B
  // uart.io.channel.bits := '0'.U

  // } .elsewhen(counterReg === 1.U){
  //   uart.io.channel.valid := false.B

  // } .elsewhen(counterReg === 2.U) {
  //   uart.io.channel.valid := true.B
  //   uart.io.channel.bits := '1'.U

  // } .elsewhen(counterReg === 3.U){
  //   uart.io.channel.valid := false.B

  // }
  


  io.tx := uart.io.txd
  io.led := true.B
}


// sender karakteren '0' til UART'en


// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}
```


#### Short summary: 

empty definition using pc, found symbol in pc: 