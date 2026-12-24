---
name: lp-dual-validator-flags
description: The lp_dual_witness_validator's script-flagged witnesses solve LPs whose FORM lp_dual_solver cannot express; re-routing changes the question
metadata:
  type: project
---

**TRAP.** `lp_dual_witness_validator.py` flags a witness when its producer imports
`scipy.optimize.linprog`, whatever the LP is. Measured 2026-12-04: 6/32 flagged, and
**none** of the 6 can be "routed through `lp_dual_solver`" without changing the
problem. That solver supports only
`min t·x s.t. Σx = n_target, Gx ≥ 0, x ≥ −M`. The six solve:

- `G x ≥ G v, x ≥ 0`, no net constraint (binding_lp_with_inter_nucleon_bonds,
  binding_window_is_a_dual_vertex_hysteresis, nfold_ip_coupling_duality_gap,
  which_functional_the_substrate_extremises). Most already compute the duals
  (`-r.ineqlin.marginals`) and simply do not emit them under the contract names.
- a box-bounded knapsack used to count vertices (benzene_assembly_spine).
- a mixed-sign-bound dual-point search whose results are recomputed in mpmath
  (collision_lagrangian_height_probe).

**Why:** the honest fix is either (a) emit `y_star`/`primal_obj`/`dual_obj`/
`duality_gap` from the solve already done (and fix the float64 linprog per the
probe directive), or (b) extend `lp_dual_solver` with a `G x ≥ b` form. Both are
producer rewrites, not re-routes. **How to apply:** do not "re-route" these; list
them, or do (a) per probe with a before/after witness diff.

Related: the red-team claim that `_M_MU_MEV = M_E_MEV * M_MU_OVER_M_E` was a float64
product was FALSE — `codata_constants.M_E_MEV` re-exports an mpf from
`codata_2022_source`. Check the runtime type before accepting a "float64" finding.
