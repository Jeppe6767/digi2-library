error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:channel.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/uart/io/channel.
	 -chisel3/util/uart/io/channel.
	 -chisel/lib/uart/uart/io/channel.
	 -uart/io/channel.
	 -scala/Predef.uart.io.channel.
offset: 549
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


  when (counterReg === 0.U) {
      uart.io.c@@hannel.valid := true.B
  uart.io.channel.bits := '0'.U

  } .elsewhen(counterReg === 1.U){
    skriv noget

  } .elsewhen(counterReg === 2.U) {
    skriv noget

  } .elsenwhen(counterReg === 3.U){
    skriv noget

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