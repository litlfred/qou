import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:physics-sm-infrared-completeness-branch",
  title:
    "Branch I Hypothesis: Infrared Completeness of the $27$-Term Massive-Neutrino Physics Standard Model Relative to QOU's Flat Low-Energy Projection",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredCompleteAgainstQou",
  },
  uses: [
    "conj:physics-sm-completeness-against-qou",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "conj:sm-gauge-truncation",
  ],
  cites: [
    "minkowski1977",
    "pdg2024",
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
    "infrared-completeness",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w8a4: zero-instance Branch I carrier `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredCompleteAgainstQou` (`extends PhysicsSmCompletenessAgainstQouQuestion`, `ker_zero : kerGsmNeutralKnotCount = 0`, `non_markov_zero : nonMarkovCentreCount = 0`, equivalent to `qouIrFlatTotalCount = 27` and `¬ PhysicsSmInfraredIncompleteAgainstQou` via `physics_sm_ir_complete_iff_not_incomplete`, consistency proved in `physicsSmInfraredBranches_both_consistent.1`) with sibling `physics-sm-infrared-completeness-branch.lean`.",
    },
  ],
});
