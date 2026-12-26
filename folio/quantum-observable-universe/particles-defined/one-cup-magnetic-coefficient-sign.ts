import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:one-cup-magnetic-coefficient-sign",
  title: "The one-cup magnetic coefficient is minus d times the cup trace ratio, and it is never positive when pair projections are weighted non-negatively",
  lean: { ref: "qou:QOU.StandardModel.MagneticCupTraceWeight.coeff_nonpos_of_pair_weight_nonneg" },
  uses: ["prop:balanced-vertex-acts-trivially-on-vacuum-quotient"],
  tags: ["magnetic-vertex", "muon-g-2", "no-go"],
  proofs: ["prf:one-cup-magnetic-coefficient-sign"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers MagneticCupTraceWeight. Commutative ring; an ordered commutative ring for the sign statement. Sorry-free, no measured value." },
  ],
});
