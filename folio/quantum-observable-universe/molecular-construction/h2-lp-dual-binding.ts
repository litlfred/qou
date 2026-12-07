import { conjecture } from "../../schema/builders";

/**
 * LP dual binding optimization for H₂.
 */
export default conjecture({
  label: "conj:h2-lp-dual-binding",
  renamedFrom: ["prop:h2-lp-dual-binding"],
  lean: { ref: "qou:QOU.Observations.h2_lp_dual_binding", validation: "not_checked" },
  title: "LP dual gives optimal $H_2$ binding",
  uses: [
    "conj:q-integer-mass-formula",
    "def:h2-molecular-braid",
    "prop:shell-filling-rule",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Demoted from prop: to conj: (owner card 2026-12-07, \"Draft all fixes as PRs\").** " +
        "The selection of the interleaved ordering is the field `ground_state_minimises` of the Lean hypothesis class `H2GroundStateSelection`, which has no instance, so a proof would assume its conclusion. The dual optimum Φ₁^sep − min_π Φ₁(π) is unconditional and is stated after the conjecture.",
    },
  ],
  tags: ["H2", "LP-dual", "binding", "optimal"],
  computation: {
    engine: "python",
    script: "computations/h2-integer-lp.py",
    witness: [
      "computations/h2-integer-lp.witness.json",
      "computations/h2-molecular-binding.witness.json",
    ],
    status: "failed",
    // status was "verified" until 2026-08-23; the cited witness's own
    // `allPassed` is false (H2 binding energy within 5% of observed (no calibration)). Per ComputationStatus,
    // "failed" = script ran, witness does NOT match expected values.
    // Nothing compared the two until scripts/check-computation-status.py.,
  },
});
