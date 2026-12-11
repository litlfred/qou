import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skewed-biderivation",
  title: "Proposition 2.2.3",
  lean: { ref: "leitner2005:Leitner2005.Thesis.prop_2_2_3_left", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc` and the cached ugb oleans; `#print axioms` shows no `sorryAx`): `prop_2_2_3_left` and `prop_2_2_3_right` in `Leitner2005/Algebra/Lie/SkewedPoisson.lean`, for $S\\mathfrak{g} = k[x_\\alpha]$ with finitely many variables and $\\pi_<$ (`PoissonAlgebra.skewedBracket`) written as $\\sum_{\\alpha>\\beta}\\partial_\\alpha a\\,\\partial_\\beta b\\,[x_\\alpha, x_\\beta]$, which is (2.2.2) on monomials. The proof needs no hypothesis on $k$; the thesis assumes a $\\mathbb{Q}$-algebra." },
  ],
  proofs: ["prf:skewed-biderivation"],
  tags: ["bi-derivation", "skewed-poisson"],
  uses: ["skewed-bracket-formula"],
  cites: ["leitner2005"],
});
