func.func @mxi8_highlights(%arg0: mxi8, %arg1: tensor<4xmxi8>) -> vector<2xmxi8> {
// <- function.builtin
//        ^ string.special.symbol
//                         ^ variable.special
//                                ^ type.builtin
//                                      ^ variable.special
//                                             ^ type.builtin
//                                                    ^ number
//                                                     ^ punctuation.delimiter
//                                                      ^ type.builtin
//                                                                ^ type.builtin
//                                                                       ^ number
//                                                                        ^ punctuation.delimiter
//                                                                         ^ type.builtin
  "foo"() {scalar = mxi8, attr = dense<tensor<2xmxi8> : [-128 : i8, 127 : i8]>} : () -> ()
// ^ function.builtin
//         ^ attribute
//                  ^ type.builtin
//                        ^ attribute
//                               ^ constructor.builtin
//                                     ^ type.builtin
//                                            ^ number
//                                             ^ punctuation.delimiter
//                                              ^ type.builtin
//                                                       ^ number
//                                                              ^ type.builtin
  %0 = "foo"() : () -> vector<2xmxi8>
// ^ variable.special
//     ^ function.builtin
//                     ^ type.builtin
//                            ^ number
//                             ^ punctuation.delimiter
//                              ^ type.builtin
  test.op <mxi8.flag> !vendor.ty<mxi8_extra>
// ^ function.builtin
//         ^ keyword
//                    ^ type
//                               ^ keyword
  return %0 : vector<2xmxi8>
// ^ function.builtin
//       ^ variable.special
//            ^ type.builtin
//                   ^ number
//                    ^ punctuation.delimiter
//                     ^ type.builtin
}
