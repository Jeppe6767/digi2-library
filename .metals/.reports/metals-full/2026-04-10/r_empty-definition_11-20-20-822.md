error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:IO.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/IO.
	 -chisel3/IO#
	 -chisel3/IO().
	 -chisel3/util/IO.
	 -chisel3/util/IO#
	 -chisel3/util/IO().
	 -chisel/lib/uart/IO.
	 -chisel/lib/uart/IO#
	 -chisel/lib/uart/IO().
	 -IO.
	 -IO#
	 -IO().
	 -scala/Predef.IO.
	 -scala/Predef.IO#
	 -scala/Predef.IO().
offset: 237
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
  val io = IO@@(new Bundle {
    val tx = Output(Bool())
    val led = Output(Bool())
  })
  val uart = Module(new BufferedTx(100_000_000, 115200))
  


 val hello = VecInit('H'.U, 'e'.U, 'l'.U, 'l'.U, 'o'.U, ' '.U, 'W'.U, 'o'.U, 'r'.U, 'l'.U, 'd'.U, '!'.U)


  val Counter = RegInit(0.U(27.W))
  Counter := Counter + 1.U


  when (Counter === 0.U) {

  }

  when (Counter === (1 << 26).U) {
    
  }

  io.tx := uart.io.txd
  io.led := Counter(26) 
}





// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}
```


#### Short summary: 

empty definition using pc, found symbol in pc: 