import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-action-multiplicative",
  title: "Proposition 5.4 (The action on $F_n$ is multiplicative)",
  proofs: ["prf:fl-action-multiplicative"],
  lean: { ref: "fothleitner2003:FothLeitner2003.FlagManifold.prop_5_4", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "`provedIn` (fothleitner2003) removed: proved here for every $n$, for the derivatives of the actual maps. Lean `FothLeitner2003.FlagManifold.prop_5_4`: $\\mathrm{Sp}(n)$ is constructed as a Lie group (`UnitaryLie.instLieGroup`, `SpLieGroup.isSp_val`) and $\\Sigma\\backslash\\mathrm{Sp}(n)$ as a manifold with a smooth right action (`QuotientManifold.isManifold`, `contMDiff_act`, with the slice `Expectation.exists_slice`); $\\kappa$ descends to exactly one field $\\aleph$ and the action is multiplicative. The theorem is about the values of the fields at points (erratum E5.1: right action; E5.4: $\\aleph$ is a 4-vector field, not a quatrisson structure for $n\\ge3$). The version for any homogeneous space is `isMultiplicative_descent`. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  uses: ["prop:fl-bruhat-quatrisson-flag", "def:fl-mult-act", "lem:fl-kappa-multiplicative"],
  cites: ["fothleitner2003"],
});
