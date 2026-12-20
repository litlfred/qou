import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:haar-modular-automorphism-pivotal",
  title: "The Haar modular automorphism as two-sided pivotal torus translation",
  tags: ["gauge-group", "quantum-group", "haar-state", "modular-automorphism"],
  cites: ["woronowicz1987", "klimyk-schmudgen1997"],
  lean: {
    ref: "qou:QOU.AlgebraicSubstrate.OqSU2.modularAut_eq_twoSided",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "def:quantum-gauge-group", "prop:quantum-gauge-group-maximal-torus"],
  proofs: ["prf:haar-modular-automorphism-pivotal"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-16",
      body:
        "Detangled from def:quantum-gauge-group under Owner Q1 Option 2 (#15279). Formalised sorry-free over generic `[CommRing R]` in `CompactQuantumMetrics/OqSU2Characters.lean` (`modularAut_eq_twoSided`) and `CompactQuantumMetrics/OqSU2HaarState.lean` (`haarStateUnits_modular`).",
    },
  ],
});
