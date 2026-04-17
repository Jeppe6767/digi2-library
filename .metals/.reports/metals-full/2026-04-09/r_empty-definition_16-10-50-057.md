error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:bits.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/uart/io/channel/bits.
	 -chisel3/uart/io/channel/bits#
	 -chisel3/uart/io/channel/bits().
	 -chisel3/util/uart/io/channel/bits.
	 -chisel3/util/uart/io/channel/bits#
	 -chisel3/util/uart/io/channel/bits().
	 -chisel/lib/uart/uart/io/channel/bits.
	 -chisel/lib/uart/uart/io/channel/bits#
	 -chisel/lib/uart/uart/io/channel/bits().
	 -uart/io/channel/bits.
	 -uart/io/channel/bits#
	 -uart/io/channel/bits().
	 -scala/Predef.uart.io.channel.bits.
	 -scala/Predef.uart.io.channel.bits#
	 -scala/Predef.uart.io.channel.bits().
offset: 487
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
text:
```scala
import chisel3._
import chisel3.util._

import chisel.lib.uart._ // bruger UART library ting
 // i parentesen er hhv. clock freq og det sidste baud-rate

/**
  * This is the top level to for the UART output and a test blinking LED.
  */
class SerialPort(frequ: Int) extends Module {
  val io = IO(new Bundle {
    val tx = Output(Bool())
    val led = Output(Bool())
  })
  val uart = Module(new BufferedTx(100_000_000, 115200))
  
  uart.io.channel.valid := true.B
  uart.io.channel.bit@@s := '0'.U

  // sender karakteren '1' til UART'en
  uart.io.channel.valid := true.B
  uart.io.channel.bits := '1'.U


  io.tx := true.B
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