error id: 7FB8F92DE54DE5D94621BBB186345C7D
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab7/src/main/scala/SerialPort.scala
### java.lang.IndexOutOfBoundsException: -1

occurred in the presentation compiler.



action parameters:
offset: 938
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
  val loopCounter = RegInit(0.U(4.W))

  uart.io.channel.ready := false.B
  uart.io.channel.valid := false.B


  when (Counter === (1 << 25).U) {
      loopCounter := loopCounter + 1.U
      uart.io.channel.ready := true.B
      uart.io.channel.valid := true.B
      uart.io.channel.bits := hello(loopCounter)


      when (loopCounter === 11.U) {
        loopCounter := 0.U
      } .otherwise ()@@
   }





  io.tx := uart.io.txd
  io.led := Counter(26) 
}


// generate Verilog
object SerialPort extends App {
  emitVerilog(new SerialPort(100000000))
}
```


presentation compiler configuration:
Scala version: 3.3.7-bin-nonbootstrapped
Classpath:
<HOME>\AppData\Local\Coursier\cache\v1\https\repo1.maven.org\maven2\org\scala-lang\scala3-library_3\3.3.7\scala3-library_3-3.3.7.jar [exists ], <HOME>\AppData\Local\Coursier\cache\v1\https\repo1.maven.org\maven2\org\scala-lang\scala-library\2.13.16\scala-library-2.13.16.jar [exists ]
Options:





#### Error stacktrace:

```
scala.collection.LinearSeqOps.apply(LinearSeq.scala:129)
	scala.collection.LinearSeqOps.apply$(LinearSeq.scala:128)
	scala.collection.immutable.List.apply(List.scala:79)
	dotty.tools.dotc.util.Signatures$.applyCallInfo(Signatures.scala:244)
	dotty.tools.dotc.util.Signatures$.computeSignatureHelp(Signatures.scala:101)
	dotty.tools.dotc.util.Signatures$.signatureHelp(Signatures.scala:88)
	dotty.tools.pc.SignatureHelpProvider$.signatureHelp(SignatureHelpProvider.scala:46)
	dotty.tools.pc.ScalaPresentationCompiler.signatureHelp$$anonfun$1(ScalaPresentationCompiler.scala:498)
	scala.meta.internal.pc.CompilerAccess.withSharedCompiler(CompilerAccess.scala:149)
	scala.meta.internal.pc.CompilerAccess.withNonInterruptableCompiler$$anonfun$1(CompilerAccess.scala:133)
	scala.meta.internal.pc.CompilerAccess.onCompilerJobQueue$$anonfun$1(CompilerAccess.scala:210)
	scala.meta.internal.pc.CompilerJobQueue$Job.run(CompilerJobQueue.scala:153)
	java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	java.base/java.lang.Thread.run(Thread.java:1583)
```
#### Short summary: 

java.lang.IndexOutOfBoundsException: -1