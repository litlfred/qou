import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:physics-sm-completeness-against-qou",
  title:
    "Completeness of the Standard Model against the exhausted operator algebra",
  conjectureKind: "formal",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion",
  },
  uses: [
    "meqou-foundations:prop:hecke-braid-three-faithful",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
    "meqou-foundations:conj:groupoid-hecke-realization",
    "conj:sm-gauge-truncation",
    "prop:balanced-writhe-neutral-state-low-strands",
  ],
  cites: [
    "minkowski1977",
    "pdg2024",
    "bharathram-birman-brendle2026-burau4",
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
  tags: [
    "appendix",
    "standard-model",
    "open-problem",
    "operator-completeness",
    "dark-sector",
    "hecke-kernel",
    "key-result",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w8a4: packages the zero-instance primary formal-question class `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmCompletenessAgainstQouQuestion` together with the conditional dichotomy `physics_sm_ir_completeness_exclusive_dichotomy` and constructive consistency proof `physicsSmCompletenessAgainstQouQuestion_both_branches_consistent` (`(27, 0, 0)` infrared-complete vs `(28, 1, 0)` `ker rho_{G_SM}`-incomplete) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean`, paired with 85-dps dimensionless suppression evaluations (`selected = none`, `0` float64) in `computations/standard_model/sm-completeness-and-obstructions.witness.json`.",
    },
  ],
});
