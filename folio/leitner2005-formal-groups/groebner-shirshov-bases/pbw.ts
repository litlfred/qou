import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:pbw",
  title: "Corollary 3.2.2 (PBW)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.cor_3_2_2", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Lean (bean sfpq): `cor_3_2_2` in `Leitner2005/RingTheory/GroebnerShirshov/PBW.lean`: the non-decreasing monomials in a basis indexed by any linearly ordered set are a basis of the enveloping algebra, over any commutative ring. The enveloping algebra is the free algebra modulo the relations; `U_universal` proves its universal property. The consequence that $U\\mathfrak{g}$ and $S\\mathfrak{g}$ are isomorphic as modules is `pbwEquivSymmetric` and `nonempty_equiv_symmetric` in `PBWUniversal.lean` (2026-12-23), which also identifies the presentation with Mathlib's `UniversalEnvelopingAlgebra` (`equivUEA`, `pbwBasisUEA`). `cor_3_2_2_pbw` is the earlier proof for a finite basis." },
  ],
  proofs: ["prf:pbw"],
  tags: ["pbw"],
  uses: ["prop:jacobi-gs", "thm:division"],
  cites: ["leitner2005"],
});
