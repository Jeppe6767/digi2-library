error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:select.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/select.
	 -chisel3/select#
	 -chisel3/select().
	 -chisel3/util/select.
	 -chisel3/util/select#
	 -chisel3/util/select().
	 -chisel/lib/uart/select.
	 -chisel/lib/uart/select#
	 -chisel/lib/uart/select().
	 -select.
	 -select#
	 -select().
	 -scala/Predef.select.
	 -scala/Predef.select#
	 -scala/Predef.select().
offset: 544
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
  counterReg = counterReg + 1.U


    switch (counterReg) {
    is (0.U) {@@select := "b0001".U}
    is (1.U) {select := "b0010".U}
    is (2.U) {select := "b0100".U}
    is (3.U) {select := "b1000".U}
  }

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