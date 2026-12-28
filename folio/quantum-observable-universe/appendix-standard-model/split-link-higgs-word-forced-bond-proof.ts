import { proof } from "../../schema/builders";

export default proof({
  label: "prf:split-link-higgs-word-forced-bond",
  of: "prop:split-link-higgs-word-forced-bond",
  title: "Proof of a strand never crossed by a braid word is never touched by it, and in the figure eight plus unknot word the free strand meets the rest in exactly one positive and one negative crossing",
  lean: { ref: "qou:QOU.StandardModel.HiggsSplitLinkBond.never_crossed_absent" },
  uses: ["prop:split-link-higgs-word-forced-bond"],
});
