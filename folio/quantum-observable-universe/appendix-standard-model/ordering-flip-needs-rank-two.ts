import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ordering-flip-needs-rank-two",
  title: "An up/down mass-ordering flip between two generations forces a nonzero minor, so no rank-one flavour array produces it",
  lean: { ref: "qou:QOU.StandardModel.OrderingFlipNeedsRankTwo.not_rankOne_of_flip" },
  uses: ["prop:charm-strange-share-generation-label", "prop:quark-mass-array-rank-and-off-diagonal-isospectrality"],
  tags: ["quarks", "charm-strange", "mass-matrix", "ordering"],
  proofs: ["prf:ordering-flip-needs-rank-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers OrderingFlipNeedsRankTwo (round 2 of the charm/strange attack, 2026-12-18). Strictly ordered commutative ring. Sorry-free, no measured value." },
  ],
});
