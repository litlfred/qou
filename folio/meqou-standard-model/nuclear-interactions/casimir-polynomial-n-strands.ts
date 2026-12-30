import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:casimir-polynomial-n-strands",
  title: "The polynomial equation of the Casimir on n strands",
  lean: { ref: "qou:QOU.Nuclear.JimboEveryN.casimir_polynomial_every_item" },
  proofs: ["prf:casimir-polynomial-n-strands"],
  uses: ["prop:casimir-quadratic-one-more-strand", "prop:jucys-murphy-sum-is-casimir", "prop:two-row-content-spin-casimir", "meqou-foundations:prop:uq-sl2-bialgebra"],
  tags: ["casimir", "isospin", "idempotents", "quantum-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Nuclear.JimboEveryN.casimir_polynomial_every_item. Axioms propext, Classical.choice, Quot.sound at most. That p_k is the projection on the modules of highest weight n - 2k, and that C is a polynomial in J, is `QOU.Nuclear.JimboEveryN.highest_weight_every_item` (`QOU/Nuclear/JimboHighestWeight.lean`). Issue #21299." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, n-strand Casimir cluster). Lean, sorry-free: `JimboEveryN.tower_cas_nodal` (the equation); the projections are `lagIdem_complete` and `mul_lagIdem`, and the value of the Jucys–Murphy sum on them is `jimboTowerGeneric`, whose element `J` is `jmJ`. The exclusion of the value 2 is `cas_two_eq_zero`, the commutator relation on n strands `tower_EFrel`, the induction step `tensorV_nodal_two` and `nodal_of_nodal_mul_two`. That the polynomial has least degree is not proved in Lean and not claimed." },
  ],
});
