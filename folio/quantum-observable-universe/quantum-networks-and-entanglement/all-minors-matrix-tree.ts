import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:all-minors-matrix-tree",
  title: "The all-minors matrix-tree theorem over a commutative ring",
  lean: { ref: "qou:MathlibExt.Electrical.AllMinors.det_rows",
    validation: "not_checked",
  },
  cites: ["chaiken1982", "biggs1993"],
  proofs: ["prf:all-minors-matrix-tree"],
  tags: ["matrix-tree-theorem", "graph-laplacian", "rooted-forests", "determinant", "electrical-network"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/Electrical/AllMinors.lean, no sorry and no axiom. The displayed identity is det_rows (with D_leads for the forests and D_not_leads for the maps with a cycle); D_block is the block-determinant lemma behind the minor reading. The Kirchhoff paragraph is lean/MathlibExt/Electrical/MatrixTree.lean, no sorry and no axiom: det_groundLap (directed form) and matrix_tree (symmetric weights, spanning trees); AllMinors imports it but does not rederive it from det_rows." },
  ],
});
