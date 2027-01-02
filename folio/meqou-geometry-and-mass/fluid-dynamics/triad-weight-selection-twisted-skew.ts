import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:triad-weight-selection-twisted-skew",
  title: "Selection rule and twisted skew symmetry of transfer between weight blocks",
  lean: { ref: "qou:QOU.FluidDynamics.HaarTriadWeight.triad_weight_selection" },
  proofs: ["prf:triad-weight-selection-twisted-skew"],
  uses: ["prop:haar-energy-budget-q-laplacian"],
  tags: ["triad", "selection-rule", "energy-transfer", "quantum-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.FluidDynamics.HaarTriadWeight.triad_weight_selection. Axioms propext, Classical.choice, Quot.sound at most. Issue #21123." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-r6wy). Lean, sorry-free: `q_ns_haar_triad_weight` (`isWeight_pbwMono`, `haarState_eq_zero_of_isWeight`, `coupling_*_eq_zero`, `triad_*_eq_zero`, `coupling_*_twisted_skew`, `coupling_*_skew_on_support`), `q_ns_skew_block_coupling` (`skewD_*_eq`, `symD_*_eq`, `skewD_*_ne_zero_iff`)." },
  ],
});
