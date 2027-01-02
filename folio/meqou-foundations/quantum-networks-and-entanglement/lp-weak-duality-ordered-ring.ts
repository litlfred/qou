import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lp-weak-duality-ordered-ring",
  renamedFrom: ["meqou-annexes:prop:lp-weak-duality-ordered-ring"],
  title: "Weak duality for a standard-form linear program over an ordered commutative ring",
  lean: { ref: "qou:QOU.Optimization.lp_weak_duality_every_item",
    validation: "not_checked",
  },
  cites: ["schrijver1986theory", "rivin2003"],
  proofs: ["prf:lp-weak-duality-ordered-ring"],
  tags: ["linear-programming", "weak-duality", "ordered-ring", "lp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.lp_weak_duality_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/LPWeakDuality.lean, no sorry and no axiom: lp_weak_duality, and lp_duality_gap_nonneg for the gap form." },
  ],
});
