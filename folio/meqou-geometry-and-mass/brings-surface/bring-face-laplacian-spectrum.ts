import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:bring-face-laplacian-spectrum",
  title: "Minimal polynomial and spectrum of the Bring face Laplacian",
  lean: { ref: "qou:QOU.Brings.DualLaplacianSpectrum.bring_face_laplacian_spectrum_every_item" },
  uses: ["prop:bring-spanning-tree-counts"],
  cites: ["biggs1993"],
  tags: ["brings-surface", "regular-map", "graph-laplacian", "graph-spectrum", "golden-ratio"],
  proofs: ["prf:bring-face-laplacian-spectrum"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Brings.DualLaplacianSpectrum.bring_face_laplacian_spectrum_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21185." },
    {
      kind: "status",
      date: "2026-12-25",
      body: "KG backfill, bean `qou-6hun`. Lean, sorry-free, no axiom beyond Lean's standard three: `QOU/BringsSurface/BringDualLaplacianSpectrum.lean` (`lap2_symm`, `dual_min_poly`, `dual_min_poly_minimal`, `trace_pow`, `multiplicities_unique`, `dual_tree_count_arith`). The face Laplacian `lap2` is built in `BringAmpereWire.lean`. The passage from the minimal polynomial to an eigenbasis (spectral theorem for a real symmetric matrix, rationality of the characteristic polynomial) is standard and used, not re-proved.",
    },
  ],
});
