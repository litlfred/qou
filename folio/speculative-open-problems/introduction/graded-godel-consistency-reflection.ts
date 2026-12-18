import { remark } from "../../schema/builders";

export default remark({
  label: "rem:graded-godel-consistency-reflection",
  title: "Lawvere diagonalisation, degree-zero jet horizons, and stratified Gödel consistency reflection",
  lean: {
    ref: "qou:QOU.InformationTheory.GradedGodelCompletenessAndInnerOuterCA",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Wires QOU.InformationTheory.GradedGodelCompletenessAndInnerOuterCA (bean qou-ggdl, PR #10148: outer_observer_decides_every_property, lawvere_diagonal_obstruction, inner_intent_cannot_self_decide, counterIntentGate, guarded_feedback_unique_consistent_jet, horizon_degree_zero_obstruction, guardedCounterIntentJetHorizon, graded_soundness_and_completeness, outer_order_proves_inner_consistency) and QOU.InformationTheory.GeometryOfIncompleteness (bean qou-cxks).",
    },
  ],
  uses: [
    "rem:causal-writhe-and-tarski-decidability",
    "quantum-observable-universe:thm:graded-observational-completeness-and-inner-outer-ca",
    "quantum-observable-universe:thm:geometry-of-incompleteness",
    "quantum-observable-universe:prop:incompleteness-implies-horizon",
    "quantum-observable-universe:prop:reeb-turing-completeness-classical",
  ],
  cites: ["goedel1931", "lawvere1969"],
  tags: ["goedel-incompleteness", "consistency", "lawvere-diagonal", "jet-horizon", "cellular-automata", "rung-0"],
});
