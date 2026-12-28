import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:doublet-loop-two-closures",
  title: "The rank two doublet has two closures, the antisymmetric snake with loop value minus the quantum two and the pivotal closure with plus the quantum two, and only the pivotal one is invariant under a hypercharge scalar",
  lean: { ref: "qou:QOU.StandardModel.VevDoubletLoopClosure.eps_eq_neg_pivotal" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["vev", "closure", "pivotal", "hypercharge"],
  proofs: ["prf:doublet-loop-two-closures"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers VevDoubletLoopClosure. Any commutative ring with q q^{-1} = 1. Sorry-free, no measured value." },
  ],
});
