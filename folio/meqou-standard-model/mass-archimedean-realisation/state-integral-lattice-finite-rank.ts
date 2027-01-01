import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:state-integral-lattice-finite-rank",
  title: "The lattice of state integrals is spanned by max(A,B) of them",
  lean: { ref: "qou:QOU.QBeta.StateIntegral.row_zero_in_window" },
  proofs: ["prf:state-integral-lattice-finite-rank"],
  uses: [],
  cites: ["fantini-wheeler2024"],
  tags: ["state-integral", "q-holonomic", "q-difference"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, q-difference cluster). Lean, sorry-free: `StateIntegral.row_zero_in_window` (row 0), combined with `ell_collapse` (the rows above it, each a unit times an element of row 0), `row_zero_fg_bound` (a generating set of at most max(A,B) elements). The relations are the hypothesis class `StateIntegral.Recursion`; no instance from the integrals themselves is given in Lean. The remarks that the number cannot be lowered, on negative rows and on A = B are not in Lean." },
  ],
});
