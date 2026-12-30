import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-row-content-spin-casimir",
  title: "The content sum of a two-row shape is the quantum Casimir of the paired spin module",
  lean: { ref: "qou:QOU.Nuclear.TwoRowSpinDuality.two_row_spin_every_item" },
  proofs: ["prf:two-row-content-spin-casimir"],
  uses: ["meqou-foundations:prop:quantum-schur-weyl-duality", "prop:uqsu4-casimir-from-full-twist", "prop:full-twist-two-row-isospin"],
  cites: ["jimbo1986"],
  tags: ["schur-weyl", "casimir", "two-row", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.TwoRowSpinDuality.two_row_spin_every_item (QOU/Nuclear/TwoRowSpinEveryItem.lean); before, it named part (b) only. The shapes in (b) and (c) are now Young diagrams with at most two rows, and the content sum is a sum over the cells. Axioms propext, Classical.choice, Quot.sound at most. Issue #21304." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, spin-isospin cluster). Lean, sorry-free: `TwoRowSpinDuality.jm_spectral` (b), `casimir_eq_smul` with `K_E`, `K_F`, `commutator` (a), `jm_injective` (c); the sum over the boxes of a Young diagram is `TwoRowContentSum.sum_cells_qp_eq_jm`. The duality is a hypothesis in Lean (`TwoRowJimboData`), and is used in the text only." },
  ],
});
