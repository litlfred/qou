import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-gauge-group-maximal-torus",
  title: "Diagonal character classification and maximal-torus points of $\\mathcal{O}_q(\\mathrm{SU}(2))$",
  tags: ["gauge-group", "quantum-group", "maximal-torus", "characters"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.OqSU2.characters_eq_maximal_torus",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "def:quantum-gauge-group", "def:maximal-torus"],
  proofs: ["prf:quantum-gauge-group-maximal-torus"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Detangled from def:quantum-gauge-group under Owner Q1 Option 2 (#15279). Formalised sorry-free over generic `[CommRing R]` in `CompactQuantumMetrics/OqSU2Characters.lean` (`char_eq_diagChar`, `charConv_diagChar`, `charEquivUnits`, `exists_nondiag_char_at_one`, `zeroWeightFunctional_rightTrans_char`, `zeroWeightFunctional_leftTrans_char`).",
    },
  ],
});
