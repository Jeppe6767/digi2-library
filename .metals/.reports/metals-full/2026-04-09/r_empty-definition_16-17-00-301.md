error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:tickReg.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/tickReg.
	 -chisel3/tickReg#
	 -chisel3/tickReg().
	 -chisel3/util/tickReg.
	 -chisel3/util/tickReg#
	 -chisel3/util/tickReg().
	 -chisel/lib/uart/tickReg.
	 -chisel/lib/uart/tickReg#
	 -chisel/lib/uart/tickReg().
	 -tickReg.
	 -tickReg#
	 -tickReg().
	 -scala/Predef.tickReg.
	 -scala/Predef.tickReg#
	 -scala/Predef.tickReg().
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
  

  val counterReg = RegInit(0.U(2.W))
  counterReg = ti@@ckReg + 1.U


  switch sel

  uart.io.channel.valid := true.B
  uart.io.channel.bits := '0'.U

  uart.io.channel.valid = false.B

  uart.io.channel.valid = true.B
  uart.io.channel.bits = '1'.U

  uart.io.channel.valid = false.B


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