import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-content-spin-casimir",
  title: "The content sum of a two-row shape is the quantum Casimir of the paired spin module",
  lean: { ref: "qou:QOU.Nuclear.TwoRowSpinDuality.jm_spectral" },
  proofs: ["prf:two-row-content-spin-casimir"],
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "prop:uqsu4-casimir-from-full-twist", "prop:full-twist-two-row-isospin"],
  cites: ["jimbo1986"],
  tags: ["schur-weyl", "casimir", "two-row", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `TwoRowSpinDuality.jm_spectral` (b), `casimir_eq_smul` with `K_E`, `K_F`, `commutator` (a), `jm_injective` (c); the sum over the boxes of a Young diagram is `TwoRowContentSum.sum_cells_qp_eq_jm`. The duality is a hypothesis in Lean (`TwoRowJimboData`), and is used in the text only." },
  ],
});
