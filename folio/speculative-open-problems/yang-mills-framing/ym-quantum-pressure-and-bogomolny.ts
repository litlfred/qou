import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ym-quantum-pressure-and-bogomolny",
  title: "Ordered-patch monotonicity, $n = 1$ versus $n \\ge 2$ Temperley--Lieb shift, Bogomolny flatness, and simplicial $2$-Stokes",
  interprets: "prop:ym-two-strand-quantum-pressure-gap",
  lean: {
    ref: "qou:QOU.GaugeGroups.TwoStrandQuantumPressureMassGap.local_patch_quantum_pressure_and_gap_monotone",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.GaugeGroups.TwoStrandQuantumPressureMassGap (one_strand_zero_crossing_gap, two_strand_temperley_lieb_projector_gap_from_pressure, positivity_and_classical_vanishing_dichotomy, local_patch_quantum_pressure_and_gap_monotone; PR #15177), QOU.BraidsAndKnots.MassGapKeystone, QOU.MassTheory.YangMillsVacuumFlat (Bogomolny ||F||^2 = c_2 + 2||F^-||^2 and instanton_not_flat), and QOU.Lifting.ShapedTetrahedraScAndNonAbelianStokes.",
    },
  ],
  uses: [
    "prop:ym-two-strand-quantum-pressure-gap",
    "quantum-observable-universe:prop:discrete-quantum-pressure",
    "quantum-observable-universe:thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "quantum-observable-universe:prop:crossing-energy-gap",
    "quantum-observable-universe:prop:vacuum-state",
    "quantum-observable-universe:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes",
  ],
  tags: ["yang-mills", "quantum-pressure", "bogomolny", "non-abelian-stokes", "rung-3a"],
});
