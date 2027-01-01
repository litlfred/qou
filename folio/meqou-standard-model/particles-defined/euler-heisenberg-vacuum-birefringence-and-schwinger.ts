import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:euler-heisenberg-vacuum-birefringence-and-schwinger",
  title:
    "Algebraic scaling and upper-bound consequences of cleared Euler--Heisenberg birefringence, $\\omega^6$ cross-section, and Schwinger/mass-ratio premises",
  lean: {
    ref: "qou:QOU.StandardModel.EulerHeisenbergVacuumBirefringenceAndSchwingerBridge.eh_vacuum_birefringence_lbl_and_schwinger_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/euler_heisenberg_birefringence_and_schwinger_probe.py",
    witness: [
      "computations/standard_model/euler-heisenberg-birefringence-and-schwinger.witness.json",
    ],
  },
  uses: [
    "def:photon",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "schwinger1951",
    "codata2022",
  ],
  proofs: ["prf:euler-heisenberg-vacuum-birefringence-and-schwinger"],
  tags: [
    "euler-heisenberg",
    "vacuum-birefringence",
    "light-by-light",
    "schwinger-field",
    "photon",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global instances, standard axioms `[propext, Classical.choice, Quot.sound]`, with explicit integer non-vacuity `eh_schwinger_premises_nonvacuous_over_Int`) in `QOU/StandardModel/EulerHeisenbergVacuumBirefringenceAndSchwingerBridge.lean` (`eh_vacuum_birefringence_lbl_and_schwinger_package`). Dual 128/120/85-dps experimental comparison lives in Volume IV (`rem:euler-heisenberg-vacuum-birefringence-and-schwinger-comparison`).",
    },
  ],
});
