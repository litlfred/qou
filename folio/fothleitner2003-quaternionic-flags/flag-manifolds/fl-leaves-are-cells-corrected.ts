import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:fl-leaves-are-cells-corrected",
  title: "Theorem 5.7, corrected (a $4$-vector field whose leaves are the Bruhat cells)",
  proofs: ["prf:fl-leaves-are-cells-corrected"],
  lean: { ref: "fothleitner2003:FothLeitner2003.BruhatField.leaves_are_cells", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Added on the author's card choice \"Add it, merge when checks pass\" (2026-12-23 01:49:43Z), after \"Find a true version\" (2026-12-23 00:22:06Z). Lean, for every n, every point and all positive weights: `BruhatField.leaves_are_cells`, which collects `contrSpan_alephU` (the image is the tangent space of the orbit of the unitriangular group), `rank_alephU` (the rank), `isConnected_cell` and `subset_cell` (a connected set of constant rank lies in one cell); `alephU_mul` shows that the field is well defined on the flag manifold; `#print axioms` shows only propext, Classical.choice, Quot.sound. Leaves are treated in Lean through these properties of subsets of the flag manifold with its quotient topology; Mathlib has no immersed integral manifolds." },
  ],
  uses: ["fl-spheroid-and-flag", "fl-matrix-subgroups", "rem:fl-leaves-are-cells-withdrawn"],
  cites: ["fothleitner2003"],
});
