import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:character-expansion-order",
  title: "In the full character expansion the string tension survives: the order is 8·Rt·Rx, reached only by the flat disc in the fundamental",
  lean: { ref: "qou:QOU.StandardModel.ColourCharacterExpansionOrder.character_expansion_order" },
  uses: ["prop:string-tension-u-adic-order"],
  tags: ["confinement", "wilson-loop", "area-law", "character-expansion", "string-tension"],
  proofs: ["prf:character-expansion-order"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourCharacterExpansionOrder (epic qou-f2xg). Oriented cubical surfaces with coefficients in any commutative ring, any dimension; the minimal-surface bound is from CubicalMinimalSurface. Sorry-free, no measured value." },
  ],
});
