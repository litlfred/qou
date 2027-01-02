import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lp-strong-duality",
  renamedFrom: ["meqou-annexes:prop:lp-strong-duality"],
  title: "Strong duality for a standard-form real linear program",
  lean: { ref: "qou:QOU.Optimization.lp_strong_duality_items",
    validation: "not_checked",
  },
  uses: ["prop:lp-weak-duality-ordered-ring"],
  cites: ["rivin2003", "schrijver1986theory"],
  proofs: ["prf:lp-strong-duality"],
  tags: ["linear-programming", "strong-duality", "farkas-lemma", "lp-dual"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Optimization.lp_strong_duality_items. Axioms propext, Classical.choice, Quot.sound at most. Issue #21157." },
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/LPStrongDuality.lean, no sorry and no axiom. lp_strong_duality is stated under the class MatrixFarkas A a c (the Farkas alternative for the data); lean/ToricConicOpt/MatrixFarkasInstance.lean proves the instance matrixFarkas_of_coneClosed for all real data from MathlibExt.FinitelyGeneratedConeClosed (farkas_alternative_real), and lp_strong_duality_uncond there, named by lean.ref, is the unconditional form stated here. Parts 1 and 3 are unconditional because that instance is in scope. Part 1 is lp_dual_feasible_of_lower_bound; part 3 is lp_zero_duality_gap." },
  ],
});
