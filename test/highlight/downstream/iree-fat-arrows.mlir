// IREE 4b4135ccb21f, compiler/src/iree/compiler/Dialect/Stream/IR/test/cmd_parameter_ops.mlir:46-48.
// The arrows surround the payload. Brace-internal positions below are synthetic.
  %result, %result_timepoint = stream.cmd.parameter.load await(%wait) => {
//                                                                    ^ operator
    %key[%param_offset] : !stream.resource<constant>{%size}
  } => !stream.timepoint
//  ^ operator

  test.op { => %v }
//          ^ operator
  test.op { %x => %v }
//             ^ operator
  test.op { "k" => %v }
//              ^ operator
