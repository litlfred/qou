import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-mirror-weight-lines",
  title: "Off the classical point, the mirror maps of the vacuum algebra are exactly the maps that swap its two weight lines",
  lean: { ref: "qou:QOU.StandardModel.CkmMirrorWeightLines.mirror_iff_swaps_weight_lines" },
  uses: ["prop:ckm-mirror-is-vacuum-deck"],
  tags: ["ckm", "vacuum-algebra", "weight-lines"],
  proofs: ["prf:ckm-mirror-weight-lines"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers CkmMirrorWeightLines. Commutative ring; a domain for the characterisations. Sorry-free, no measured value." },
  ],
});
