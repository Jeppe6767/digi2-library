error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala:ready.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/uart/io/channel/ready.
	 -chisel3/uart/io/channel/ready#
	 -chisel3/uart/io/channel/ready().
	 -chisel3/util/uart/io/channel/ready.
	 -chisel3/util/uart/io/channel/ready#
	 -chisel3/util/uart/io/channel/ready().
	 -chisel/lib/uart/uart/io/channel/ready.
	 -chisel/lib/uart/uart/io/channel/ready#
	 -chisel/lib/uart/uart/io/channel/ready().
	 -uart/io/channel/ready.
	 -uart/io/channel/ready#
	 -uart/io/channel/ready().
	 -scala/Predef.uart.io.channel.ready.
	 -scala/Predef.uart.io.channel.ready#
	 -scala/Predef.uart.io.channel.ready().
offset: 599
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
  
  val hello = VecInit('H'.U, 'e'.U, 'l'.U, 'l'.U, 'o'.U, ' '.U, 'W'.U, 'o'.U, 'r'.U, 'l'.U, 'd'.U, '!'.U)

  val Counter = RegInit(0.U(27.W))
  Counter := Counter + 1.U







  when (Counter === 1.U) {
    uart.io.channel.rea@@dy := true.B
  }

  when (Counter === (1 << 25).U) {
      for (i <- 0 until hello.length) {
        uart.io.channel.valid := true.B
        uart.io.channel.bits := hello(i)
      }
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