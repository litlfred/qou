import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-link-higgs-word-forced-bond",
  title: "A strand never crossed by a braid word is never touched by it, and in the figure eight plus unknot word the free strand meets the rest in exactly one positive and one negative crossing",
  lean: { ref: "qou:QOU.StandardModel.HiggsSplitLinkBond.fig8Split_mutual" },
  uses: ["prop:brunnian-binding-channel"],
  tags: ["split-link", "figure-eight", "braid-word", "crossings"],
  proofs: ["prf:split-link-higgs-word-forced-bond"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 1). Covers HiggsSplitLinkBond. Permutations of the natural numbers; the energy identity over any field. Sorry-free, no measured value." },
  ],
});
