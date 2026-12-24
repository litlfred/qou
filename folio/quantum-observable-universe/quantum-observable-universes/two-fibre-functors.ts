import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-fibre-functors",
  title: "Two fibre functors on a symmetric category",
  lean: {
    ref: "qou:MathlibExt.FibreIsom.two_fibre_functors",
    validation: "leanok",
  },
  proofs: ["prf:two-fibre-functors"],
  uses: ["prop:fibre-functor-atlas"],
  cites: ["deligne1990"],
  tags: ["fibre-functor", "tannakian", "faithfully-flat", "coend"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean: `two_fibre_functors` is items 1 to 3, for functors to `ModuleCat R`. The criterion for the vanishing of a symbol is `tc_eq_zero_iff`; flatness is `flat` and `faithfullyFlat`; the comparison of ranks is `map_rk_eq_zero_iff` and `finrank_range_eq`; the step that extends a partial isomorphism is `sum_mul_ne_one` and `exists_partialPoint_ge`; the maximal one is `nonempty_algHom`. Items 1 and 2 hold over any commutative ring. Item 3 needs an algebraically closed field: over a field that is not closed, a nontrivial torsor under the automorphism group gives two fibre functors that are not isomorphic.",
    },
  ],
});
