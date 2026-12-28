import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "Bean qou-dsce: lean.ref is now `descentProjection_split`, which proves the direct sum and items 1 and 2 for a morphism with a left inverse in any R-linear category. Item 1 used to say that lifted modes commute with the curvature; that holds only for lifts of modes that already do, and the item now says so." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `EigenspaceDecomposition` is a structure recording the image of $\\hat\\tau_n$ and the set of its non-fixed points, not a theorem; the direct-sum decomposition $\\mathrm{End}_{\\mathbf{C}}(A_{n+1}) = \\mathcal{A}^{\\mathrm{desc}}_{n+1} \\oplus \\mathcal{A}^{\\mathrm{trans}}_{n+1}$ with $\\mathcal{A}^{\\mathrm{trans}}_{n+1} = \\ker\\hat\\tau_n$ and the bosonic/fermionic refinement are not formalised." },
  ],
  label: "prop:descent-eigenspaces",
  examples: ["ex:descent-eigenspaces-su2"],
  title: "Eigenspaces of the descent projection",
  tags: ["descent", "eigenspace", "bosonic", "fermionic"],
  // Was `qou:QOU.Torsion.idempotent_direct_sum_decomposition`. No declaration
  // of that name exists anywhere in the tree and the canonical resolver returns
  // unresolved for it. `QOU.Torsion.EigenspaceDecomposition`
  // (`lean/QOU/Torsion/Descent.lean:66`) carries this block's own
  // `\label{prop:descent-eigenspaces}` — the label is the evidence, the ref's
  // name was not. Third repair of this shape, after `thm:su2-emergence`
  // (PR #5222) and `def:ns-regular-qou` (bean `qou-2u26`).
  //
  // Masked the same way as `def:ns-regular-qou`: the block has a co-located
  // sibling `descent-eigenspaces.lean`, and `walkBlocks` resolves the sibling
  // FIRST, so every checker audited the stub and passed while the library ref
  // sat dead. Found by the label test in `qou-szd6`, not by any gate.
  lean: { ref: "qou:MathlibExt.RetractEndomorphisms.descentProjection_split",
    validation: "not_checked",
  },
  uses: [
    "def:descent-involution",
    "rem:algebraic-filter",
  ],
  proofs: ["prf:descent-eigenspaces"],
});
