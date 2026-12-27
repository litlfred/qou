import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plancherel-term-7-rescaling",
  title: "Rescaling forces $\\alpha = 1/W_{\\geq 4}$ in the high-tower residue identity, and one-signed deep blocks violate it",
  lean: { ref: "qou:QOU.WedderburnMass.PlancherelTerm7.plancherel_term_7_rescaling" },
  uses: ["def:deep-block-trace-mass", "prop:molien-weight-probability", "prop:cell-depth-truncation"],
  proofs: ["prf:plancherel-term-7-rescaling"],
  tags: ["molien", "trace", "gb-depth", "mass", "counterexample", "lean"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Under the owner's definition B (bean qou-j4cz). Lean: plancherel-term-7-rescaling.lean, Mathlib only, axioms propext, Classical.choice, Quot.sound. The remark after the statement records that the high-tower residue identity is false for n >= 5 (Lean: every one-signed argument at n = 5; that x = 1 is one-signed, tau(e_lambda) = w_lambda > 0, is a prose step resting on QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight and QOU.MassTheory.MolienWeightProbability.molienWeight_pos, not formalised in this file). The identity, formerly a conjecture, was retired to fsh-guts (retired-blocks/mass-habiro-plancherel-2026-12-26) on the owner's card 2026-12-26 14:38:50Z, option \"Retire it and fix dependents\"." },
  ],
});
