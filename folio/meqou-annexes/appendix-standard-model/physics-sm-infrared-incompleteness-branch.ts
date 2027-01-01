import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:physics-sm-infrared-incompleteness-branch",
  title:
    "Branch II Hypothesis: Infrared Incompleteness of the $27$-Term Physics Standard Model via Surviving $G_{\\mathrm{SM}}$-Neutral Topological Knot States in $\\ker\\rho_{G_{\\mathrm{SM}}}$",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredIncompleteAgainstQou",
  },
  uses: [
    "conj:physics-sm-completeness-against-qou",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:conj:groupoid-hecke-realization",
  ],
  cites: [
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
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Tracked by bean qou-w8a4: zero-instance Branch II carrier `QOU.StandardModel.StandardModelCompletenessAndObstructions.PhysicsSmInfraredIncompleteAgainstQou` (`extends PhysicsSmCompletenessAgainstQouQuestion`, `extra_ir_pos : 0 < kerGsmNeutralKnotCount ∨ 0 < nonMarkovCentreCount`, equivalent to `27 < qouIrFlatTotalCount` and `¬ PhysicsSmInfraredCompleteAgainstQou` via `physics_sm_ir_complete_iff_not_incomplete`, consistency proved in `physicsSmInfraredBranches_both_consistent.2`) with sibling `physics-sm-infrared-incompleteness-branch.lean`.",
    },
  ],
});
