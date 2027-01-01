import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tensor-force-misses-spin-singlet",
  title: "The tensor force does not act on the spin singlet and lowers the lowest triplet state",
  lean: { ref: "qou:QOU.QBeta.TensorCouplingSinglet.tensorOp_mulVec_singlet" },
  proofs: ["prf:tensor-force-misses-spin-singlet"],
  uses: ["prop:isospin-singlet-binds-more"],
  tags: ["tensor-force", "deuteron", "spin-singlet", "two-nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-v1a8, Coulomb and isospin cluster). Lean, sorry-free, in `TensorCouplingSinglet`: `tensorOp_mulVec_singlet`, `tensorOp_annihilates_singlet` (a, by the matrices), `lowerEigenOf_is_eigenvalue`, `lowerEigenOf_lt_left_of_ne`, `lowerEigenOf_lt_right_of_ne` (b, with the square root given as a number whose square is known). The reading for nucleons is not in Lean." },
  ],
});
