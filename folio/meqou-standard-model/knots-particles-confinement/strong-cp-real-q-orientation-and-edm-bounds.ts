import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:strong-cp-real-q-orientation-and-edm-bounds",
  title:
    "Hermitian $3 \\times 3$ determinant reality, real- and complex-$q$ balanced quantum-integer imaginary parts, reduced-mass inequalities, and Jarlskog discriminant positivity",
  lean: {
    ref: "qou:QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge.strong_cp_real_q_orientation_and_edm_package",
    validation: "leanok",
  },
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/standard_model/strong_cp_real_q_orientation_and_edm_bounds_probe.py",
    witness: [
      "computations/standard_model/strong-cp-real-q-orientation-and-edm-bounds.witness.json",
    ],
  },
  uses: [
    "def:hadron",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "jarlskog1985",
    "ellis-gaillard1979",
    "khriplovich-vainshtein1994-theta-jarlskog",
    "abel2020-nedm",
  ],
  proofs: ["prf:strong-cp-real-q-orientation-and-edm-bounds"],
  tags: [
    "strong-cp",
    "real-q-orientation",
    "jarlskog",
    "electric-dipole-moment",
    "hadron",
    "yukawa",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/StandardModel/StrongCPRealQOrientationAndEDMBoundsBridge.lean` (`strong_cp_real_q_orientation_and_edm_package`, with constructive non-vacuity `strong_cp_real_q_edm_premise_nonvacuous`). Dual 128-dps python-flint and 120-dps mpmath numerical audit lives in `rem:strong-cp-real-q-orientation-and-edm-bounds-comparison`.",
    },
  ],
});
