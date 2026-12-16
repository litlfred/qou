import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ym-two-strand-quantum-pressure-gap",
  title: "Commutative-ring derivation of the two-strand skein gradient and crossing-energy gap from bulk quantum pressure",
  lean: {
    ref: "qou:QOU.GaugeGroups.TwoStrandQuantumPressureMassGap.quantum_pressure_determines_skein_and_mass_gap",
    validation: "leanok",
  },
  proofs: ["prf:ym-two-strand-quantum-pressure-gap"],
  uses: [
    "sec:yang-mills-framing-intro",
    "quantum-observable-universe:prop:discrete-quantum-pressure",
    "quantum-observable-universe:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "quantum-observable-universe:prop:crossing-energy-gap",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Exact narrative counterpart of QOU.GaugeGroups.TwoStrandQuantumPressureMassGap.quantum_pressure_determines_skein_and_mass_gap (PR #15177): [CommRing R] (q q_inv : R) (hq_unit : q * q_inv = 1), all eight conjuncts stated with cleared factor 2 (two_Delta_q = h_q * (q - 1)^2).",
    },
  ],
  tags: ["yang-mills", "quantum-pressure", "crossing-energy", "commring", "rung-3a"],
});
