import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sdp-weak-duality",
  title: "Weak duality and the zero-slack optimality certificate for a real semidefinite program",
  lean: { ref: "qou:QOU.Mathlib.SDPDuality.weak_duality",
    validation: "not_checked",
  },
  cites: ["todd2001", "boyd-vandenberghe-2004", "horn-johnson-2013"],
  proofs: ["prf:sdp-weak-duality"],
  tags: ["semidefinite-programming", "weak-duality", "complementary-slackness", "sdp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/SDPDuality.lean, no sorry and no axiom. Part 1 is traceInner_nonneg_of_posSemidef; part 2 is weak_duality (named by lean.ref); part 3 is strong_duality, which despite its name proves only that a feasible pair with tr(SX) = 0 has equal objectives (a certificate), not that such a pair exists. Optimality in part 3 is the immediate consequence via part 2." },
  ],
});
