error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/Display.scala:
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/Display.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/UInt.
	 -chisel3/UInt#
	 -chisel3/UInt().
	 -chisel3/util/UInt.
	 -chisel3/util/UInt#
	 -chisel3/util/UInt().
	 -UInt.
	 -UInt#
	 -UInt().
	 -scala/Predef.UInt.
	 -scala/Predef.UInt#
	 -scala/Predef.UInt().
offset: 335
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/Display.scala
text:
```scala
import chisel3._
import chisel3.util._

/**
  * This is the top level to develop the display multiplexing circuit.
  * The multiplexing circuit is in the DisplayMultiplexer.
  */
class Display(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val sw = Input(UInt(16.W))
    val seg = Output(UInt(7.W))
    val an = Output(@@UInt(4.W))
  })

  val dispMux = Module(new DisplayMultiplexer(maxCount))

  // Simulate the price and sum input with the switches
  dispMux.io.price := io.sw(7, 0)
  dispMux.io.sum := io.sw(15, 8)

  // Connect the display
  io.seg := dispMux.io.seg
  io.an := dispMux.io.an
}

// generate Verilog
object Display extends App {
  emitVerilog(new Display(100000))
}
```


#### Short summary: 

empty definition using pc, found symbol in pc: 