import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lp-duality-hypothesis-iff-bounded",
  title: "An operator-selection LP has a zero-gap optimal pair exactly when it is feasible and bounded below",
  lean: { ref: "qou:QOU.BraidKnot.OperatorSelectionLP.nonempty_hasFiniteLPDuality_iff",
    validation: "not_checked",
  },
  uses: ["def:lp-duality-hypothesis-class", "meqou-foundations:prop:lp-weak-duality-ordered-ring"],
  cites: ["schrijver1986theory"],
  proofs: ["prf:lp-duality-hypothesis-iff-bounded"],
  tags: ["linear-programming", "strong-duality", "operator-selection", "lp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/OperatorSelectionStrongDuality.lean, no sorry and no axiom. Gives a proved home to the third paragraph of def:lp-duality-hypothesis-class. Decls: QOU.Optimization.farkas_inequality_fintype, QOU.Optimization.exists_optimal_pair (part 1), OperatorSelectionLP.exists_optimal_pair, feasible_and_bounded, nonempty_hasFiniteLPDuality_iff (part 2)." },
  ],
});
