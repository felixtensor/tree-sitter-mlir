#CSR = #sparse_tensor.encoding<{ map = (d0, d1) -> (d0 : dense, d1 : compressed) }>
// <- attribute
//     ^ attribute
//                               ^ keyword

#COO = #sparse_tensor.encoding<{
  map = (i, j) -> (i : compressed(nonunique), j : singleton(soa))
}>

func.func private @sparse_tensor_encodings(
  tensor<?x?xf32, #CSR>,
//^ type.builtin
  tensor<?x?xf32, #COO>
)

func.func private @address_spaces(
  memref<8xi32, #amdgpu.address_space<fat_raw_buffer>>,
//^ type.builtin
//                                    ^ keyword
  memref<8xi32, #gpu.address_space<workgroup>>
//^ type.builtin
//                                 ^ keyword
)

func.func private @emitc_types(
  !emitc.array<30x!emitc.opaque<"int">>,
//^ type
//             ^ number
//                 ^ type
//                                ^ string
  !emitc.opaque<"status_t">
//^ type
//              ^ string
)

func.func @emitc_attrs() {
  emitc.call_opaque "f"() {args = [#emitc.opaque<"attr">],
//^ function.builtin
//                  ^ string
//                                                ^ string
                            template_args = [!emitc<opaque<"byte">>]} : () -> ()
//                          ^ attribute
//                                           ^ type
//                                                   ^ keyword
//                                                          ^ string
  return
//^ function.builtin
}

func.func private @bare_keywords(
  !foo.a<memref>,
//       ^ keyword
  !foo.a<tuple>,
//       ^ keyword
  !foo.a<array<3 x memref>>,
//                 ^ keyword
  !llvm.struct<(array<3 x ptr>)>,
//                        ^ keyword
  !llvm.func<void (...)>
//                 ^ punctuation.delimiter
)

func.func private @nested_builtin_tuple(
  !foo.a<tuple<tensor<4xi8>>>,
//       ^ type.builtin
//             ^ type.builtin
  !foo.a<array<3 x tuple<opaque<"x", "y">>>>
//                 ^ type.builtin
//                       ^ type.builtin
)

module attributes {
  llvm.cgprofile = [#llvm.cgprofile_entry<from = @from, to = @to, count = 222>],
//                                               ^ string.special.symbol
//                                                ^ string.special.symbol
//                                                           ^ string.special.symbol
//                                                            ^ string.special.symbol
  acc.routine_info = #acc.routine_info<[@acc_routine_0]>,
//                                      ^ string.special.symbol
//                                       ^ string.special.symbol
  test.quoted = #test.quoted<@"0", @"quoted", @"a\nb">,
//                           ^ string.special.symbol
//                            ^ string.special.symbol
//                                 ^ string.special.symbol
//                                   ^ string.special.symbol
//                                                ^ string.escape
  test.nested = #test.nested<@mod::@sym, @mod::@"0", @"mod"::@sym>,
//                           ^ string.special.symbol
//                               ^ operator
//                                 ^ string.special.symbol
//                                             ^ string.special.symbol
//                                                    ^ string.special.symbol
//                                                           ^ string.special.symbol
  test.fallback = #test.fallback<@ name, @ "str", @0>,
//                               ^ punctuation.special
//                                 ^ keyword
//                                       ^ punctuation.special
//                                         ^ string
//                                                ^ punctuation.special
//                                                 ^ number
  test.opaque = #foo.dialect<!x@#!@#>,
//                             ^ punctuation.special
  test.colon_fallback = #review.data<@key::value>
//                                   ^ string.special.symbol
//                                       ^ punctuation.delimiter
//                                        ^ punctuation.delimiter
//                                         ^ keyword
} {}
