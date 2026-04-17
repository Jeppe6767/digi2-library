import chisel3._

class Delay extends Module {
  val io = IO(new Bundle {
    val din = Input(UInt(8.W))
    val dout = Output(UInt(8.W))
  })

  val res = Wire(UInt())

  // ***** your code starts here *****
  val reg1 = RegInit (0.U(8.W))
  reg1 := io.din
  val reg2 = RegInit (0.U(8.W))
  reg2 := reg1



  // ***** your code ends here *****
  io.dout := reg2
  res := io.dout

}