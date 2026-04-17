import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class Mux5Test extends AnyFlatSpec with ChiselScalatestTester { // sbt "testOnly Mux5Test" for at teste
  "Mux5" should "pass" in {
    test(new Mux5()) { dut =>    // write your test here 000 001 010 011 101
      for (sel <- 0 to 4 ) {
        dut.io.a.poke (11.U)
        dut.io.b.poke (22.U)
        dut.io.c.poke (33.U)
        dut.io.d.poke (44.U)
        dut.io.e.poke (55.U)
        dut.io.sel.poke (sel) // ændrer dette
        dut.clock.step ()
        println("Result is: " +
          dut.io.y.peekInt ()) }


    }
  }
}
