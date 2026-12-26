import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cup-weighted-line-counts-letters",
  title: "On the cup-weighted line the first-order trace counts letters, so it depends on the written word and the line is not a braid representation at first order",
  lean: { ref: "qou:QOU.StandardModel.CupLineWordArtefacts.first_sigma_inv" },
  uses: ["prop:balanced-vertex-acts-trivially-on-vacuum-quotient"],
  tags: ["magnetic-vertex", "braid-word", "muon-g-2"],
  proofs: ["prf:cup-weighted-line-counts-letters"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster I part 2). Covers CupLineWordArtefacts. Commutative ring R, ring A. The all-orders statement g_e = 2 for braid-preserving deformations is LeptonGFactorTree.electron_magnetic_response_eq_trace, cited, not this block. Sorry-free, no measured value." },
  ],
});
