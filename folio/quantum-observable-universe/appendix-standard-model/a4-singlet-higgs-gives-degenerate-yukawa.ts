import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:a4-singlet-higgs-gives-degenerate-yukawa",
  title: "A Yukawa form whose Higgs sits in a one dimensional character of the tetrahedral group is diagonal with entries equal up to a cube root of unity",
  lean: { ref: "qou:QOU.StandardModel.A4SingletHiggsDegenerateYukawa.yukawa_singlet_diagonal" },
  uses: [],
  tags: ["a4", "yukawa", "generations", "no-go"],
  proofs: ["prf:a4-singlet-higgs-gives-degenerate-yukawa"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers A4SingletHiggsDegenerateYukawa. Any commutative ring in which 2 is cancellable. Sorry-free, no measured value." },
  ],
});
