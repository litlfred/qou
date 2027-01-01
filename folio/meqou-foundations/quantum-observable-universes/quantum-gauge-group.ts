import { definition } from "../../schema/builders";

export default definition({
  label: "def:quantum-gauge-group",
  defines: ["quantum-gauge-group"],
  title: "Quantum gauge group",
  tags: ["gauge-group", "quantum-group", "coend", "aether-algebra"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  lean: {
    ref: "qou:QOU.QuantumGaugeGroup",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "prop:tannaka-krein-reconstruction"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Owner Q1 Option 2 (#15279): detangled def:quantum-gauge-group into three blocks (def:quantum-gauge-group, prop:quantum-gauge-group-maximal-torus backed by `QOU.AlgebraicSubstrate.OqSU2.charEquivUnits`, and prop:haar-modular-automorphism-pivotal backed by `QOU.AlgebraicSubstrate.OqSU2.modularAut_eq_twoSided`) and corrected 'symmetric braiding eigenvalue' to 'chiral Hecke braiding'.",
    },
  ],
});
