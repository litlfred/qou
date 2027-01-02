import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fivetwo-saddle-integral",
  renamedFrom: ["meqou-annexes:prop:fivetwo-saddle-integral"],
  title:
    "The three saddle values of $5_2$ as one real integral",
  tags: ["five-two", "dilogarithm", "integral", "trace-field"],
  lean: {
    ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_integral_every_item",
    validation: "leanok",
  },
  proofs: ["prf:fivetwo-saddle-integral"],
  uses: ["prop:fivetwo-saddle-sum-rule"],
  cites: [],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_integral_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
    { kind: "status", date: "2026-12-22", body: "Lean: sum_re_cLiTwoExt_eq_integral, with the roots given by their elementary symmetric functions 2, 3, 1 and convergence at each root as a hypothesis. The closed value in the last paragraph combines this with fiveTwo_saddle_sum_rule by hand. Bean qou-j0w1." },
  ],
});
