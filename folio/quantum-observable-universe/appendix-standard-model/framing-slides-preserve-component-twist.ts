import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:framing-slides-preserve-component-twist",
  title: "Framing slides change per-strand twists by a coboundary of the closure permutation, so the total twist of each closed component is invariant",
  lean: { ref: "qou:QOU.StandardModel.FramedBraidTwistMonodromy.FramedBraidWord.componentTwistSum_framingSlide_eq" },
  uses: ["prop:component-framing-constant-on-knots"],
  tags: ["framing", "framed-braid", "markov-moves"],
  proofs: ["prf:framing-slides-preserve-component-twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers FramedBraidTwistMonodromy. Framed braid words (word, integer twist vector) with the Ko–Smolinski semidirect product. Sorry-free, no measured value." },
  ],
});
