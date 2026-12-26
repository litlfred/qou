import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-cost-blind-to-lp-degeneracy",
  title: "A trace cost with an inserted element cannot move the dual variable off zero",
  lean: { ref: "qou:QOU.Confinement.MarkovCostBlindToSignBlock.y_0_eq_zero_of_braidCost_left",
    validation: "not_checked",
  },
  uses: ["prop:operator-selection-lp", "rem:operator-selection-lp-degeneracy", "thm:jones-markov-trace"],
  proofs: ["prf:markov-cost-blind-to-lp-degeneracy"],
  tags: ["linear-programming", "lp-dual", "degeneracy", "trace-form-radical", "operator-selection"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QOU.Confinement Lean module with no block (bean qou-luez, epic qou-qm2d). Module: lean/QOU/Confinement/MarkovCostBlindToSignBlock.lean, no sorry and no axiom. Part 1 is braidCost_left_perp / braidCost_right_perp (through braidCostLeft_pairing / braidCostRight_pairing); part 2 is y_0_eq_zero_of_braidCost_left (the lean.ref) and y_0_eq_zero_of_braidCost_right, which apply QOU.ParticleInteractions.y_0_eq_zero_of_cost_perp_radical from lean/QOU/Confinement/operator_selection_lp.lean. Ring-first: R is a commutative ring with no zero divisors, no order. The instance in H_n(q) (S = the blocks of partitions with three or more rows, on which the convention-D trace vanishes) is described in the module docstring only and is not a theorem of this module; the block names it as the intended application, not as part of the statement. Proved negative of bean qou-ndsa (owner card 2026-12-19). The triage noted it could instead be a remark under operator-selection-lp." },
  ],
});
