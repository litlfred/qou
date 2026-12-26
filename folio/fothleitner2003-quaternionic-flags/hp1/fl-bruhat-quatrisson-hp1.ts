import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-bruhat-quatrisson-hp1",
  title: "Proposition 4.1 (The Bruhat quatrisson structure on $\\mathbb{HP}^1$)",
  proofs: ["prf:fl-bruhat-quatrisson-hp1"],
  lean: { ref: "fothleitner2003:FothLeitner2003.QuatrissonAction.prop_4_1_sp2", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "`provedIn` (fothleitner2003) removed: proved here, on the Lie group, under the hypotheses listed below. Lean `FothLeitner2003.QuatrissonAction.prop_4_1_sp2`: $\\kappa$ is an element of $\\bigwedge^4$ of the smooth vector fields of $\\mathrm{Sp}(2)$ over the smooth functions, with the Schouten bracket that extends the bracket of vector fields, and $[\\kappa,\\kappa]=0$; it descends to exactly one field $\\aleph$, which is again a smooth 4-vector field with zero bracket and is $\\Sigma$-invariant. Mathlib has neither $\\mathrm{Sp}(2)$ nor the quotient manifold, so they enter as hypotheses: $\\mathrm{Sp}(2)$ as a Lie group with a faithful smooth representation onto the matrices with $gg^*=1$ whose derivative at $1$ is an isomorphism onto the skew-Hermitian matrices (`IsSp`), and $\\mathbb{HP}^1$ as a 4-dimensional manifold with a smooth transitive right action whose stabiliser is $\\Sigma$ and on which a function is smooth when its pull-back to the group is. No Lean instance of these hypotheses is constructed. The brackets of invariant fields are `lie_left`, `lie_right`, `lie_left_right` and `br_kappaVF`. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  uses: ["fl-hp1-kappa", "def:fl-quatrisson", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
