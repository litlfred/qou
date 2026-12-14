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
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): hypothesis class H2GroundStateSelection (no instance)" },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "**Open conjecture, tracked by bean `qou-fycw`.** The selection claim is not proved; "+
        "the bean records what remains open.",
    },
  ],
});
