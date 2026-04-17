error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/BufferedTx.
	 -chisel3/BufferedTx#
	 -chisel3/BufferedTx().
	 -chisel3/util/BufferedTx.
	 -chisel3/util/BufferedTx#
	 -chisel3/util/BufferedTx().
	 -chisel/lib/uart/BufferedTx.
	 -chisel/lib/uart/BufferedTx#
	 -chisel/lib/uart/BufferedTx().
	 -BufferedTx.
	 -BufferedTx#
	 -BufferedTx().
	 -scala/Predef.BufferedTx.
	 -scala/Predef.BufferedTx#
	 -scala/Predef.BufferedTx().
offset: 120
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
text:
```scala
import chisel3._
import chisel3.util._

import chisel.lib.uart._ // bruger UART library ting

val uart = Module(new Buff@@eredTx(100000000, 115200)) // i parentesen er hhv. clock freq og det sidst baud-rate

/**
  * This is the top level to for the UART output and a test blinking LED.
  */
class SerialPort(frequ: Int) extends Module {
  val io = IO(new Bundle {
    val tx = Output(Bool())
    val led = Output(Bool())
  })
  io.tx := true.B
  io.led := true.B
}

uart.io.channel.valid := true.B
uart.io.channel.bits := '0'.U


// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}
```


#### Short summary: 

empty definition using pc, found symbol in pc: 