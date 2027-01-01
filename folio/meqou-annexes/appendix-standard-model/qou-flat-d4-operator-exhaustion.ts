import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-flat-d4-operator-exhaustion",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_vs_physics_sm_operator_set_comparison",
    validation: "leanok",
  },
  title:
    "Flat-modulus single-doublet $d \\le 4$ operator exhaustion on $\\Lambda^{\\mathrm{even}} K^5$, bijection with the $27$-term massive-neutrino Standard Model, two-operator incompleteness of the $25$-term minimal Standard Model, and $d = 5$ Weinberg uniqueness",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "meqou-foundations:prop:levi-grading-fermat-cubic",
    "thm:weinberg-dim5-rg-and-chiral-ckm-alpha",
  ],
  cites: [
    "lohitsiri-tong2020-hypercharge-flt",
    "minkowski1977",
    "babu-leung-pantaleone1993",
    "weinberg1979",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/sm_completeness_and_obstructions_probe.py",
    witness:
      "computations/standard_model/sm-completeness-and-obstructions.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:qou-flat-d4-operator-exhaustion"],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "anomaly-cancellation",
    "weinberg-operator",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Statement reworded on the owner tap 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\": H₂ is a non-carrier Hecke (2,1)-hook state in the UV, the electroweak doublet is the T(2,8) carrier of N12. No mathematical change. Former wording: \"flat-modulus, single-doublet, mass-dimension\".",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved by decidable finite exhaustion (`0` `sorry`, `0` custom axioms, `0` `Classical.choice`, `0` `ℝ/ℂ`) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`qou_vs_physics_sm_operator_set_comparison`, combining `even_exterior_k5_weyl_count_16`, `anomaly_cancellation_cleared_identities`, the `30`/`27`/`25` set-theoretic operator census, and `exhaustive_matter_higgs_singlets_d4_and_d5`), with sibling witness `qou-flat-d4-operator-exhaustion.lean` and 85-dps computation `computations/standard_model/sm-completeness-and-obstructions.witness.json` (bean qou-w8a4).",
    },
  ],
});
