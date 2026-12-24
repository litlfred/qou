import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
  lean: {
    ref: "qou:QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package",
    validation: "leanok",
  },
  title:
    "Tetrahedral drift cancellation with isotropic second moment, uniqueness of the Sweedler geometric mean, and the Euler derivation $q\\,\\partial_q$ on $R[q, q^{-1}]$",
  uses: [
    "prop:discrete-quantum-pressure",
  ],
  cites: ["reshetikhin-turaev1990"],
  proofs: ["prf:tetrahedral-drift-sweedler-mean-and-euler-operator"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_ffz_vertex_row34_mirror_probe.py",
    witness:
      "computations/standard_model/sm-ffz-vertex-row34-mirror.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "appendix",
    "standard-model",
    "quantum-pressure",
    "tetrahedral",
    "laurent-polynomial",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-10",
      body:
        "Proved in `QOU/StandardModel/TransferChannelAndQuantumPressureCalculus.lean` (no `sorry`, no custom axioms, no fractions; Laurent polynomials via Mathlib `LaurentPolynomial`): `tetrahedral_drift_cancels_and_isotropic`, `unimodular_uniaxial_cometric`, `sweedler_geometric_mean_unique`, `euler_T`, `euler_leibniz`, `euler_C_mul` (R-linearity; `euler` is a ring-level additive map, not a `LinearMap`, so the module stays pre-transcription T2), `euler_quantum_pressure_identities`, bundled as `tetrahedral_sweedler_euler_package`. Compiled single-threaded 2026-12-10. Supplies the content behind the integer checks `2(-2) + 4 = 0`, `(q^7)^2 = q^14` and the hand-written Euler coefficients of the SM-36 blocks (owner card 2026-12-10, PR #13366).",
    },
  ],
});
