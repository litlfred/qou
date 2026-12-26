import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hypercharge-scale-not-anomaly-fixed",
  title: "Anomaly freedom does not fix the hypercharge scale; the neutral line is the least faithful glue",
  lean: { ref: "qou:QOU.StandardModel.HyperchargeScaleNotAnomalyFixed.neutral_iff_least" },
  uses: ["prop:anomaly-free-neutral-forces-hypercharge", "prop:hypercharge-glue-witt-class"],
  cites: ["geng-marshak1989", "minahan-ramond-warner1990"],
  tags: ["appendix", "standard-model", "hypercharge", "anomaly", "named-choice"],
  proofs: ["prf:hypercharge-scale-not-anomaly-fixed"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers HyperchargeScaleNotAnomalyFixed (named choice N42). Part 1 over a commutative ring (and Q for the example); part 2 integer arithmetic. Minimality of the winding is the remaining input; nothing adopted. Sorry-free." },
  ],
});
