import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-parity-counts-components",
  title: "The parity of a braid word's writhe is the sign of its permutation, so it counts the components of the closure",
  lean: { ref: "qou:QOU.AlphaEM.WrithePerm.writhe_parity_eq_components" },
  uses: ["conj:gauge-hecke-realization"],
  tags: ["braid-group", "writhe", "components", "permutation-sign"],
  proofs: ["prf:writhe-parity-counts-components"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 1). Covers WrithePermutationSign (namespace QOU.AlphaEM.WrithePerm). Sorry-free, no measured value." },
  ],
});
