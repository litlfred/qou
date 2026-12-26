import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quark-weight-lines-not-subrepresentations",
  title: "Neither weight line of the rank-two fibre is a subrepresentation, so a value of T3 is a state of the fibre and not a strand label",
  lean: { ref: "qou:QOU.StandardModel.QuarkWeightStateReading.weight_lines_not_subrep" },
  uses: ["def:labelled-mass-trace", "def:quark"],
  tags: ["quarks", "weak-isospin", "fibre", "ribbon-category"],
  proofs: ["prf:quark-weight-lines-not-subrepresentations"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers QuarkWeightStateReading (bean qou-3aii). Nontrivial commutative ring. Sorry-free, no measured value." },
  ],
});
