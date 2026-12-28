import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jucys-murphy-power-sums-casimir",
  title: "Power sums of the Jucys–Murphy eigenvalues and the isospin Casimir",
  lean: { ref: "qou:QOU.Nuclear.SpectralDualityTransfer.jucys_murphy_power_sums_every_item" },
  proofs: ["prf:jucys-murphy-power-sums-casimir"],
  uses: ["prop:two-row-content-spin-casimir", "prop:full-twist-two-row-isospin"],
  tags: ["jucys-murphy", "casimir", "chebyshev", "isospin"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.SpectralDualityTransfer.jucys_murphy_power_sums_every_item (QOU/Nuclear/ContentPowerSumsEveryItem.lean); before, it named jmPow_spectral only. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, braid trace cluster). Lean, sorry-free: `SpectralDualityTransfer.jmPow_spectral` (a), with `dick_cas` for the value of the polynomial and `dick_eq_chebyshevC` for the comparison with the Chebyshev polynomial of Mathlib; `jmPow_eq_iff` (b). An operator form for a given family of block projections is `jmPow_casimir_operator`. That the sum of the k-th powers of the Jucys–Murphy elements acts by this scalar on the seminormal module is `seminormalRep_jmPowSum` in `HeckeTemperleyLieb/SeminormalInequivalence.lean`." },
  ],
});
