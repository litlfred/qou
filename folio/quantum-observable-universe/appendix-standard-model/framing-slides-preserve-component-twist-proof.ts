import { proof } from "../../schema/builders";

export default proof({
  label: "prf:framing-slides-preserve-component-twist",
  of: "prop:framing-slides-preserve-component-twist",
  title: "Proof of framing slides change per-strand twists by a coboundary of the closure permutation, so the total twist of each closed component is invariant",
  lean: { ref: "qou:QOU.StandardModel.FramedBraidTwistMonodromy.FramedBraidWord.framingSlideEquiv_hopf_iff" },
  uses: ["prop:framing-slides-preserve-component-twist"],
});
