import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-carrier-component-counts",
  title: "Component counts of the two weak carriers: the closure of the square of a full twist on two strands has two components and the closure of the fifth power of the three-strand cycle has one",
  lean: { ref: "qou:QOU.StandardModel.WeakCarrierComponents.w_ne_t35_components" },
  uses: ["def:w-boson", "def:z-boson"],
  tags: ["torus-link", "w-boson", "z-boson", "components"],
  proofs: ["prf:weak-carrier-component-counts"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers WeakCarrierComponents. Permutations only. Sorry-free, no measured value." },
  ],
});
