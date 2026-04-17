error id: 7FB8F92DE54DE5D94621BBB186345C7D
file:///C:/Digi2/chisel-lab-master/chisel-lab-master/lab6/src/main/scala/DisplayMultiplexer.scala
### java.lang.IndexOutOfBoundsException: -1

occurred in the presentation compiler.



action parameters:
offset: 841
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
    is (0.U) {select := "b0001".U}
    is (1.U) {select := "b0010".U}
    is (2.U) {select := "b0100".U}
    is (3.U) {select := "b1000".U}
  }

  val sevSegDec.io.sw = 0.U(@@)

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