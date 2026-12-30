import { remark } from "../../schema/builders";

/**
 * Comparison of the truncated graded rho_K expansion with measured atomic
 * masses. Moved out of rem:rho-k-graded-expansion on 2026-11-15 under the
 * owner's ruling that data and fits do not belong in statements.
 */
export default remark({
  label: "rem:rho-k-graded-expansion-accuracy",
  title: "Accuracy of the truncated graded $\\rho_K$ expansion against measured masses",
  interprets: "rem:rho-k-graded-expansion",
  uses: ["rem:rho-k-graded-expansion", "rem:wedderburn-functional-atomic-reading", "def:atomic-mass-gb-nf"],
  computation: {
    engine: "mpmath",
    script: "computations/rho_k_graded_atomic_mass.py",
    witness: ["computations/rho-k-graded-atomic-mass.witness.json"],
    status: "verified",
    requires: ["numpy", "sympy", "mpmath"],
  },
  authorNotes: [],
  tags: ["rho-k", "accuracy", "codata-comparison", "production-wiring"],
});
