import { proof } from "../../schema/builders";

export default proof({
  label: "prf:b1-soft-sharpness-theorem",
  title: "Proof: the depth-two limit at a non-real shape parameter is not zero",
  uses: ["prop:b1-soft-sharpness-theorem", "prop:depth-2-identification-bloch-suslin", "thm:borel-rank-theorem", "thm:ideal-tetrahedron-volume"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Lean: item 1 `KTheory.BorelRanks.hasIndecomposableRank` with `quillenRankTheorem_fraction`; items 2 and 3 `tendsto_im_Li2qC_add_blochD` and `blochD_inv`; item 4 `QOU.HyperbolicVolume.blochD_pos'` and `blochD_neg_of_im_neg`." },
  ],
  citedSteps: [{ cite: "milnor1982" }],
});
