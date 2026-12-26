import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-stabilizer-action-dimension-count",
  title: "The colour stabiliser action class is a dimension count, and the tower's real colour triplet has no complex structure",
  lean: { ref: "qou:QOU.StandardModel.ColourBridgeObstructions.colourStabilizerAction_of_finrank_le" },
  uses: ["conj:sm-colour-stabilizer-action", "prop:octonion-colour-triplet-splitting"],
  tags: ["colour", "colour-bridge", "dimension-count"],
  proofs: ["prf:colour-stabilizer-action-dimension-count"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D part 3). Covers ColourBridgeObstructions and ColourStabilizerAction. Base ring ℚ (an ordered field for the complex-structure part). Sorry-free, no measured value." },
  ],
});
