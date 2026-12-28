import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:half-twist-carries-no-left-handed-doublet",
  title: "Labellings of a half twist constant on the closure components have at most one odd label count, so no half twist carries a left-handed quark or lepton doublet",
  lean: { ref: "qou:QOU.StandardModel.HalfTwistWeakDoubletNoGo.at_most_one_odd" },
  uses: ["prop:neutral-lepton-fixes-charges"],
  tags: ["half-twist", "weak-doublet", "chirality", "no-go"],
  proofs: ["prf:half-twist-carries-no-left-handed-doublet"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers HalfTwistWeakDoubletNoGo. Natural numbers and finite types only. Sorry-free, no measured value." },
  ],
});
