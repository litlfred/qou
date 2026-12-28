import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:level-filling-symmetry-energy",
  title: "Symmetry energy and odd–even term of filled levels",
  lean: { ref: "qou:QOU.Nuclear.LevelFilling.level_filling_every_item" },
  proofs: ["prf:level-filling-symmetry-energy"],
  uses: [],
  tags: ["symmetry-energy", "odd-even", "pauli"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.LevelFilling.level_filling_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21301." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, level-filling cluster). Lean, sorry-free: `LevelFilling.sym_eq_sum` and `sym_nonneg` (a), `filter_even` and `filter_odd` (b), `no_parity_of_poly` (c), stated there for a difference P - Q of two polynomials and with the hypothesis for all natural Z; that Z <= m is enough is in the written proof only. The case of equal steps with even numbers is `PauliLadderSymmetry.sym_energy_even`; the closed formula for e_j = j is a remark, checked by hand and by computer for n < 30, not in Lean." },
  ],
});
