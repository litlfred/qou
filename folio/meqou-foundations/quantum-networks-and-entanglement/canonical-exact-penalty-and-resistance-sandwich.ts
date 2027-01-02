import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:canonical-exact-penalty-and-resistance-sandwich",
  renamedFrom: ["meqou-annexes:prop:canonical-exact-penalty-and-resistance-sandwich"],
  title: "An exact-penalty threshold over an ordered field, series and parallel resistance sandwiches, and a pair-count identity",
  lean: { ref: "qou:ToricConicOpt.BovierKramersResistanceAndCanonicalPenalty.canonical_rho_makes_ilp_global_min",
    validation: "not_checked",
  },
  uses: ["prop:lagrangian-dual-function"],
  cites: ["doyle-snell1984", "bovier-eckhoff-gayrard-klein2002", "bovier-eckhoff-gayrard-klein2004"],
  proofs: ["prf:canonical-exact-penalty-and-resistance-sandwich"],
  tags: ["exact-penalty", "lp-dual", "ordered-field", "effective-resistance", "minimax", "binomial-count"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a ToricConicOpt Lean module with no block (bean qou-tbue, epic qou-qm2d). Module: lean/ToricConicOpt/BovierKramersResistanceAndCanonicalPenalty.lean, no sorry and no axiom (the dual value g is QOU.Optimization.LagrangianCollisionFlow.dual, lean/ToricConicOpt/LagrangianCollisionFlow.lean). Part 1: (a) violAugHeight_eq_cost_of_feasible and violSq_eq_zero_iff, (b) eqAugHeight_eq_cost_iff_zero_slack, (c) dual_le_cost_add_violLinear, (d) canonical_rho_makes_ilp_global_min (named by lean.ref) and strict_canonical_rho_separates_infeasible, (e) eqAugHeight_strictly_lifts_infeasible. Part 2: (a) series_resistance_sandwiches_max, (b) parallel_effective_resistance_sandwich, (c) tropical_q_power_effective_resistance_sandwich, (d) strict_saddle_orders_effective_resistance. Part 3: dd_mirror_coulomb_split, he3he3_tt_coulomb_split, mirror_coulomb_split_ratio_eq_two, dd_mirror_degenerate_at_zero_coulomb. Left out: section 4 of the module (EndpointConfinedProcess and companions), which is a set of definitions with one-line logical consequences rather than a mathematical result; dd_mirror_tp_gt_he3n, a restatement of part 3 as two inequalities; and a numerical comparison in one docstring, since measured values stay out." },
  ],
});
