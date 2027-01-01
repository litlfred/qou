import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-integer-growth-bounds",
  title: "Growth bounds for the symmetric $q$-integer at positive $q$",
  lean: { ref: "qou:QOU.Optimization.QIntGrowth.quantum_integer_growth_bounds",
    validation: "not_checked",
  },
  uses: ["def:q-step"],
  proofs: ["prf:quantum-integer-growth-bounds"],
  tags: ["quantum-integer", "symmetric-q-integer", "growth", "inequality", "plancherel-volume"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.QIntGrowth.quantum_integer_growth_bounds. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/QIntGrowth.lean, no sorry and no axiom. Part 1 is qint_ge_n (via qint_reflect and add_inv_ge_two); part 2 is qint_le; part 3 is qint_ge_pow; part 4 is vol_ge_classical and vol_ge_exp. qint and vol are definitions; qint is the symmetric q-integer of def:q-step, written with the summation index reflected. Since 2026-12-28 q is a unit of an ordered commutative ring (q > 0 or q >= 1 as stated), not a real number; exponents are integers (zpow)." },
  ],
});
