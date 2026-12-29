import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-bruhat-quatrisson-hp1",
  title: "Proposition 4.1 (The Bruhat quatrisson structure on $\\mathbb{HP}^1$)",
  proofs: ["prf:fl-bruhat-quatrisson-hp1"],
  lean: { ref: "fothleitner2003:FothLeitner2003.FlagManifold.prop_4_1", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "`provedIn` (fothleitner2003) removed: proved here, on the Lie group and the quotient manifold. Lean `FothLeitner2003.FlagManifold.prop_4_1`: $\\kappa$ is an element of $\\bigwedge^4$ of the smooth vector fields of $\\mathrm{Sp}(2)$ over the smooth functions, with the Schouten bracket that extends the bracket of vector fields, and $[\\kappa,\\kappa]=0$; it descends to exactly one field $\\aleph$, which is again a smooth 4-vector field with zero bracket and is $\\Sigma$-invariant. Mathlib has neither $\\mathrm{Sp}(2)$ nor the quotient manifold, so both are constructed: the unitary group of a real star algebra as a Lie group with Cayley charts (`UnitaryLie.instLieGroup`, `SpLieGroup.isSp_val`), and the cosets of $\\Sigma$ as a manifold of dimension 4 with a smooth right action (`QuotientManifold.isManifold`, `contMDiff_act`, `finrank_offDiag`), from a slice given by the inverse function theorem (`Expectation.exists_slice`). $\\mathbb{HP}^1$ is $\\Sigma\\backslash\\mathrm{Sp}(2)$ by definition. The brackets of invariant fields are `lie_left`, `lie_right`, `lie_left_right` and `br_kappaVF`. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  uses: ["fl-hp1-kappa", "def:fl-quatrisson", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
