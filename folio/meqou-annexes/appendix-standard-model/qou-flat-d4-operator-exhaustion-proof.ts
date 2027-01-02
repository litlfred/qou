import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-flat-d4-operator-exhaustion",
  of: "prop:qou-flat-d4-operator-exhaustion",
  title:
    "Proof of flat-modulus single-doublet $d \\le 4$ operator exhaustion on $\\Lambda^{\\mathrm{even}} K^5$ and set-theoretic comparison with the $25$-term and $27$-term Standard Model operator sets",
  uses: [
    "prop:qou-flat-d4-operator-exhaustion",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_vs_physics_sm_operator_set_comparison",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/sm_ffw_rows5_20_rows31_35_probe.py",
    witness:
      "computations/standard_model/sm-ffw-rows5-20-rows31-35.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved by exact kernel reduction (`decide`, `0` axioms) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`qou_vs_physics_sm_operator_set_comparison`, `even_exterior_k5_weyl_count_16`, `anomaly_cancellation_cleared_identities`, and `exhaustive_matter_higgs_singlets_d4_and_d5`).",
    },
  ],
});
