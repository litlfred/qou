import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-haar-balanced-all-degrees",
  title: "The balanced trace weight is unchanged by adding a column in every degree, while the raw weight is not",
  lean: { ref: "qou:QOU.StandardModel.ColourHaarBalancedAllDegrees.balanced_column" },
  uses: ["prop:haar-link-integral-premise"],
  tags: ["confinement", "wilson-loop", "area-law", "quantum-dimension", "weyl-character"],
  proofs: ["prf:colour-haar-balanced-all-degrees"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster D, confinement S6 group). Covers ColourHaarBalancedAllDegrees (epic qou-f2xg). Commutative ring; Weyl principal specialisation written without division. Sorry-free, no measured value." },
  ],
});
