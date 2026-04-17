error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:slowCounter.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/slowCounter.
	 -chisel3/slowCounter#
	 -chisel3/slowCounter().
	 -chisel3/util/slowCounter.
	 -chisel3/util/slowCounter#
	 -chisel3/util/slowCounter().
	 -chisel/lib/uart/slowCounter.
	 -chisel/lib/uart/slowCounter#
	 -chisel/lib/uart/slowCounter().
	 -slowCounter.
	 -slowCounter#
	 -slowCounter().
	 -scala/Predef.slowCounter.
	 -scala/Predef.slowCounter#
	 -scala/Predef.slowCounter().
offset: 417
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
text:
```scala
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
  

  val Counter = RegInit(0.U(2.W))
  slowCou@@nter := slowCounter + 1.U


  io.tx := uart.io.txd
  io.led := counterReg(0)  // Blink LED to check if counter is running
}





// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}
```


#### Short summary: 

empty definition using pc, found symbol in pc: 