error id: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/DisplayMultiplexer.scala:an.
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/DisplayMultiplexer.scala
empty definition using pc, found symbol in pc: 
empty definition using semanticdb
empty definition using fallback
non-local guesses:
	 -chisel3/io/an.
	 -chisel3/io/an#
	 -chisel3/io/an().
	 -chisel3/util/io/an.
	 -chisel3/util/io/an#
	 -chisel3/util/io/an().
	 -io/an.
	 -io/an#
	 -io/an().
	 -scala/Predef.io.an.
	 -scala/Predef.io.an#
	 -scala/Predef.io.an().
offset: 754
uri: file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/DisplayMultiplexer.scala
text:
```scala
import chisel3._
import chisel3.util._

class DisplayMultiplexer(maxCount: Int) extends Module {
  val io = IO(new Bundle {
    val sum = Input(UInt(8.W))
    val price = Input(UInt(8.W))
    val seg = Output(UInt(7.W))
    val an = Output(UInt(4.W))
  })

  val sevSeg = WireDefault("b1111111".U(7.W))
  val select = WireDefault("b0001".U(4.W))

  // *** your code starts here
  val sevSegDec = Module(new SevenSegDecoder())
  
  val tickReg = RegInit(0.U(32.W))
  val counterReg = RegInit(0.U(2.W))
  val tick = tickReg === (100_000 - 1).U
  tickReg := tickReg + 1.U
  when (tick) {
    tickReg := 0.U
    counterReg := counterReg + 1.U
  }

  switch (counterReg) {
    is (0.U) {io.an := "b0001".U}
    is (1.U) {io.an := "b0010".U}
    is (2.U) {io.a@@n := "b0100".U}
    is (3.U) {io.an := "b1000".U}
  }


  switch (select) {
    is ("b0001".U) {sevSeg := sevSegDec.io.sw(0,3)}
    is ("b0010".U) {sevSeg := sevSegDec.io.sw(4,7)}
    is ("b0100".U) {sevSeg := sevSegDec.io.sw(8,11)}
    is ("b1000".U) {sevSeg := sevSegDec.io.sw(12,15)}
  }

  // *** your code ends here

  io.seg := ~sevSeg
  io.an := ~select
}

```


#### Short summary: 

empty definition using pc, found symbol in pc: 