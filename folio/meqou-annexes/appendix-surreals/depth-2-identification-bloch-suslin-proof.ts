import { proof } from "../../schema/builders";

export default proof({
  label: "prf:depth-2-identification-bloch-suslin",
  title: "Proof: dilogarithms modulo products and $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$",
  uses: [
    "prop:depth-2-identification-bloch-suslin",
    "def:weight-two-dilogarithm-model",
    "thm:borel-rank-theorem",
    "thm:suslin-bloch-group",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: item 1 `DepthTwoModel.linearIndependent_li` and `not_finite_span_li` (any nontrivial $\\mathbb{Q}$-algebra); item 2 `KTheory.finrank_rationalKInd_three`; item 3 `DepthTwoModel.OnlyFiveTerm.exists_primitive_equiv` (any commutative ring with many units), which uses Suslin's theorem in the form `SuslinTheorem.indBloch`, proved in Lean; item 4 `DepthTwoModel.exists_onlyFiveTerm` (any commutative ring); item 5 `tendsto_im_Li2qC_add_blochD` with `cLiTwo_eq_cLiTwoExt_of_norm_le_one`." },
  ],
});
