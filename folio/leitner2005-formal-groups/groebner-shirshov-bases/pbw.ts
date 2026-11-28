import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:pbw",
  title: "Corollary 3.2.2 (PBW)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.cor_3_2_2_pbw", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc` and the cached ugb oleans; `#print axioms` shows no `sorryAx`): `cor_3_2_2_pbw` in `Leitner2005/RingTheory/GroebnerShirshov/LiePBW.lean` states and proves the corollary for a Lie algebra with a finite basis (at least two ranks): the normal-form words are a $k$-basis of $k\\langle G\\rangle/(xy - yx - [x,y])$, and `lie_normalForm_iff_sorted` identifies the normal-form words with the words $w_1\\cdots w_n$, $w_i \\le w_{i+1}$. Infinite bases, and the identification of this quotient with Mathlib's `UniversalEnvelopingAlgebra`, are not formalised." },
  ],
  proofs: ["prf:pbw"],
  tags: ["pbw"],
  uses: ["prop:jacobi-gs", "thm:division"],
  cites: ["leitner2005"],
});
