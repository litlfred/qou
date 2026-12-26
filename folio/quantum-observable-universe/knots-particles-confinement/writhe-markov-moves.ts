import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-markov-moves",
  title: "The writhe is unchanged by conjugation and shifts by one under stabilisation, so half the writhe is not a link invariant",
  lean: { ref: "qou:QOU.StandardModel.MarkovInvariance.writhe_conj" },
  uses: ["def:coulomb-charge", "prop:crossing-energy-word-functional"],
  tags: ["writhe", "markov-moves", "coulomb-charge"],
  proofs: ["prf:writhe-markov-moves"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers WritheMarkovInvariance (namespace QOU.StandardModel.MarkovInvariance). Braid words as lists of nonzero integers. Sorry-free, no measured value." },
  ],
});
