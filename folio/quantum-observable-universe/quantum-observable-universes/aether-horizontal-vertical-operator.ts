import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:aether-horizontal-vertical-operator",
  title: "Horizontal--vertical first-order operator deformation over an aether algebra",
  tags: ["substrate", "aether-algebra", "vertical-splitting", "deformation"],
  lean: {
    ref: "qou:QOU.AetherParameterRing.aether_parameter_ring",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "def:rigid-monoidal-category"],
  proofs: ["prf:aether-horizontal-vertical-operator"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Split out of def:aether-parameter under Owner Q1 Option 2 (#15279) so def:aether-parameter defines the quadratic vacuum extension k_q = k[x]/(x^2 - \\delta x + 1) and aether algebras R, while this proposition states and proves the four ring-level properties of d_q = q^{-1} d + (1 - q^{-1}) \\pi_V \\circ d matching `QOU.AetherParameterRing.aether_parameter_ring`.",
    },
  ],
});
