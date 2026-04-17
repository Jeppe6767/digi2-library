import chisel3._

/**
  * Use Mux2 components to build a 4:1 multiplexer
  */

class Mux4 extends Module {
  val io = IO(new Bundle {
    val a = Input(UInt(1.W))
    val b = Input(UInt(1.W))
    val c = Input(UInt(1.W))
    val d = Input(UInt(1.W))
    val sel = Input(UInt(2.W))
    val y = Output(UInt(1.W))
  })

  // ***** your code starts here *****
  val mux1 = Module(new Mux2 ())
  mux1.io.a := io.a
  mux1.io.b := io.b
  mux1.io.sel := io.sel(0)

  val mux2 = Module(new Mux2 ())
  mux2.io.a := io.c
  mux2.io.b := io.d
  mux2.io.sel := io.sel(0)


  val mux3 = Module(new Mux2 ())
  mux3.io.a := mux1.io.y
  mux3.io.b := mux2.io.y
  mux3.io.sel := io.sel(1)
  io.y := mux3.io.y

  // create a Mux4 component out of Mux2 components
  // and connect the input and output ports.

  // below is dummy code to make this example compile
  //io.y := io.c

  // ***** your code ends here *****
}