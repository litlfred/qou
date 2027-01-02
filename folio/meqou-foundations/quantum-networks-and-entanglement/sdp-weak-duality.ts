import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sdp-weak-duality",
  renamedFrom: ["meqou-annexes:prop:sdp-weak-duality"],
  title: "Weak duality and the zero-slack optimality certificate for a semidefinite program over an ordered ring",
  lean: { ref: "qou:MathlibExt.OrderedRing.PositiveForms.sdp_weak_duality",
    validation: "not_checked",
  },
  cites: ["todd2001", "boyd-vandenberghe-2004", "horn-johnson-2013"],
  proofs: ["prf:sdp-weak-duality"],
  tags: ["semidefinite-programming", "weak-duality", "complementary-slackness", "sdp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Restated and proved over every linearly ordered commutative ring (bean qou-sdpr; owner rule 2026-12-23 on proofs over a field). Lean MathlibExt/OrderedRing/PositiveForms.lean, sdp_weak_duality, states all three parts and the optimality. The proof completes squares without division; the spectral theorem of the earlier real version, ToricConicOpt/SDPDuality.lean, is not used. Axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/SDPDuality.lean, no sorry and no axiom. Part 1 is traceInner_nonneg_of_posSemidef; part 2 is weak_duality (named by lean.ref); part 3 is strong_duality, which despite its name proves only that a feasible pair with tr(SX) = 0 has equal objectives (a certificate), not that such a pair exists. Optimality in part 3 is the immediate consequence via part 2." },
  ],
});
