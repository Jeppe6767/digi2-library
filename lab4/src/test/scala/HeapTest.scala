
import heap._
import Heap.Operation
import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class HeapTest extends AnyFlatSpec with ChiselScalatestTester {

  behavior of "Heap"

  it should "present the currently largest number on io.root while ready and not empty" in {
    test(new TestHeap) { dut =>

      // setup a new operation
    for (tal <- 10 to 11) {
      dut.io.op.poke(Operation.Insert)
      dut.io.newValue.poke(tal.U)
      dut.io.valid.poke(1.B)

      // step to start operation
      dut.clock.step()

      // the operation has been initiated and we can deassert valid
      dut.io.valid.poke(0.B)

      // wait for the dut to get ready again
      while (!dut.io.ready.peekBoolean()) dut.clock.step()

      // the inserted value should appear as the largest value for now


      // write more test code here
    }
      dut.io.root.expect(11.U)
    }
  }

  it should "not change the stored values" in {
    // Insert a series of values and remove the root until 
    // the heap is empty while saving the root values. 
    // The set of saved values should be the same as the 
    // set of inserted values.
    test(new TestHeap) { dut =>
      // write your test code here
    for (tal2 <- 3 to 10 ) {
      dut.io.op.poke(Operation.Insert)
      dut.io.newValue.poke(tal2.U)
      dut.io.valid.poke(1.B)

      // step to start operation
      dut.clock.step()

      // the operation has been initiated and we can deassert valid
      dut.io.valid.poke(0.B)

      while (!dut.io.ready.peekBoolean()) dut.clock.step()


      dut.io.root.expect(tal2.U)
    }

    }

  }


  it should "assert empty after all numbers have been removed" in {
    test(new TestHeap) { dut =>
      // write your test code here

      for (tal3 <- 3 to 10 ) {
        dut.io.op.poke(Operation.Insert)
        dut.io.newValue.poke(tal3.U)
        dut.io.valid.poke(1.B)

        // step to start operation
        dut.clock.step()

        // the operation has been initiated and we can deassert valid
        dut.io.valid.poke(0.B)

        while (!dut.io.ready.peekBoolean()) dut.clock.step()


        dut.io.op.poke(Operation.RemoveRoot)
        dut.io.newValue.poke(tal3.U)
        dut.io.valid.poke(1.B)

        dut.clock.step()
        dut.io.valid.poke(0.B)
        while (!dut.io.ready.peekBoolean()) dut.clock.step()

      }
      // nu tjekker jeg at listen er tom
      dut.io.empty.expect(true.B)

    }
  }


  it should "assert full when 8 numbers have been inserted" in {
    test(new TestHeap) { dut =>
      // write your test code here
      for (tal2 <- 3 to 10 ) {
        dut.io.op.poke(Operation.Insert)
        dut.io.newValue.poke(tal2.U)
        dut.io.valid.poke(1.B)

        // step to start operation
        dut.clock.step()

        // the operation has been initiated and we can deassert valid
        dut.io.valid.poke(0.B)

        while (!dut.io.ready.peekBoolean()) dut.clock.step()
      }
       dut.io.full.expect(true.B)
    }
  }




  it should "deassert full after one number is removed when it was full" in {
    test(new TestHeap) { dut =>
      // write your test code here

      for (tal4 <- 3 to 10 ) {
        dut.io.op.poke(Operation.Insert)
        dut.io.newValue.poke(tal4.U)
        dut.io.valid.poke(1.B)

        // step to start operation
        dut.clock.step()

        // the operation has been initiated and we can deassert valid
        dut.io.valid.poke(0.B)

        while (!dut.io.ready.peekBoolean()) dut.clock.step()
      }

        // koden neden for fjerner tallet '5' fra listen
        dut.io.op.poke(Operation.RemoveRoot)
        dut.io.newValue.poke(5.U)
        dut.io.valid.poke(1.B)

        // step to start operation
        dut.clock.step()

        // the operation has been initiated and we can deassert valid
        dut.io.valid.poke(0.B)

        while (!dut.io.ready.peekBoolean()) dut.clock.step()


      dut.io.full.expect(false.B)

    }
  }

  it should "not change the sequence if new insertions are issued when it is full" in {
    test(new TestHeap) { dut =>
      // write your test code here

      for (tal7 <- 3 to 13 ) {
        dut.io.op.poke(Operation.Insert)
        dut.io.newValue.poke(tal7.U)
        dut.io.valid.poke(1.B)

        // step to start operation
        dut.clock.step()

        // the operation has been initiated and we can deassert valid
        dut.io.valid.poke(0.B)

        while (!dut.io.ready.peekBoolean()) dut.clock.step()
      }
      dut.io.root.expect(10.U) // fordi 10 er det 8. tal og der kun kan være 8 tal, må 10 være det senest tilføjede
    }
  }

}
