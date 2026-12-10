!c0 = complex<f32>
// <- type
//    ^ type.builtin
//           ^ punctuation.bracket
//            ^ type.builtin
//               ^ punctuation.bracket
!c1 = complex // note with < inside comment
// <- type
//    ^ type.builtin
//            ^ comment
  <i32>
//^ punctuation.bracket
// ^ type.builtin
//    ^ punctuation.bracket
func.func @complex_highlights(%arg0: complex<f32>) -> complex <f64> {
// <- function.builtin
//        ^ string.special.symbol
//                                   ^ type.builtin
//                                          ^ punctuation.bracket
//                                           ^ type.builtin
//                                              ^ punctuation.bracket
//                                                    ^ type.builtin
//                                                            ^ punctuation.bracket
//                                                             ^ type.builtin
//                                                                ^ punctuation.bracket
  irdl.operands(complex: %arg0)
// ^ function.builtin
//              ^ keyword
//                     ^ punctuation.delimiter
//                       ^ variable.special
  return
// ^ function.builtin
}
