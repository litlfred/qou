import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:a4-singlet-higgs-degenerate-yukawa",
  title: "A Higgs in a one-dimensional A₄ character gives a Yukawa form with one common mass",
  lean: { ref: "qou:QOU.StandardModel.A4SingletHiggsDegenerateYukawa.yukawa_singlet_diagonal" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["yukawa", "flavour", "A4", "no-go"],
  proofs: ["prf:a4-singlet-higgs-degenerate-yukawa"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers A4SingletHiggsDegenerateYukawa (charm–strange round 3, PR 19463). Commutative ring in which 2 is cancellable. Sorry-free, no measured value." },
  ],
});
