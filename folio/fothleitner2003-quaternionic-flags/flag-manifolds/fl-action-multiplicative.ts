import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-action-multiplicative",
  title: "Proposition 5.4 (The action on $F_n$ is multiplicative)",
  proofs: ["prf:fl-action-multiplicative"],
  lean: { ref: "fothleitner2003:FothLeitner2003.QuatrissonAction.prop_5_4_sp", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "`provedIn` (fothleitner2003) removed: proved here, for the derivatives of the actual maps. Lean `FothLeitner2003.QuatrissonAction.prop_5_4_sp`, for every $n$: $\\mathrm{Sp}(n)$ is a Lie group with a faithful smooth representation onto the matrices with $gg^*=1$ (`IsSp`), and it acts differentiably and transitively from the right on a manifold with stabiliser $\\Sigma$; then $\\kappa$ descends to exactly one field $\\aleph$ and the action is multiplicative (erratum E5.1: right action; E5.4: $\\aleph$ is a 4-vector field, not a quatrisson structure for $n\\ge3$). The version for any homogeneous space is `isMultiplicative_descent`. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  uses: ["prop:fl-bruhat-quatrisson-flag", "def:fl-mult-act", "lem:fl-kappa-multiplicative"],
  cites: ["fothleitner2003"],
});
