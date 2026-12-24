# A derived repulsive strength? The strand-cluster expansion gives a minimum only at N = 3, and the all-orders bond has none (2026-12-05)

Bean `qou-mbfv`; issues 12062, 12125. Preregistration (pushed first, 4 tests): [`PREREGISTRATION.md`](../../computations/probes/bond_cluster_expansion_minimum/PREREGISTRATION.md). Probe `cluster_min_probe.py`, witness `cluster-min.witness.json` (mpmath 40 dps, units eps = lambda = 1, no datum read). Scope (a); nothing wired.

## Literature first
Mayer cluster expansion and Ursell alternation (corpus: `UrsellPartitionFunctionB3`, b3 = -phi^T_3); Reid / Argonne / Nijmegen cores are fitted, not derived (see `2026-12-05-repulsive-partner-for-the-bond.md`).

## Idea
The 12069 lead (repulsive partner k' = 3 with strength c = 3 gives r_e = ln(9/2) lambda_pi = 1.504, 0.3 % from 3/2) had no derivation of c. Premise tested: a k-strand connected bond has amplitude C(k,2) (strand pairs inside it; k = 2 gives 1, k = 3 gives 3), range e^{-k r/lambda}, sign (-1)^k (Ursell alternation). Then V_N = -eps sum_{k=2}^{N} (-1)^k C(k,2) y^k, y = e^{-r/lambda}; N = 3 reproduces c = 3, k' = 3 with no free number.

## Results
Minima r_e/lambda_pi of V_N (none for even N):

| N | 3 | 5 | 7 | 9 | 11 |
|---|---|---|---|---|---|
| weights C(k,2) | 1.5041 | 1.1612 | 0.9631 | 0.8305 | 0.7342 |
| weights 1 (comparison) | 0.4055 | 0.3156 | 0.2626 | 0.2268 | 0.2008 |
| weights k-1 (comparison) | 1.0986 | 0.8276 | 0.6763 | 0.5772 | 0.5064 |

* P1 held: N = 3 minimum is ln(9/2) = 1.504077397 (the 12069 value). (First run reported P1 false: a tolerance of 1e-15 against a 10-digit string. Tolerance fixed to 1e-9; the number did not change.)
* P2 held: r_e drifts by 23 %, 36 %, 45 % at N = 5, 7, 9; it is not stable under adding orders.
* P3 held: the full series sums to -eps y^2/(1+y)^3, with derivative eps y(2-y)/(1+y)^4 > 0 on 0 < y < 1: monotone, **no minimum at any r > 0**.
* P4 held: even N (last term attractive) has no minimum.

## Reading (scope a)
1. **The 3/2 lead is a truncation artifact.** With a derived strength (no free c) the minimum exists only at the order where the series is cut after the first repulsive term, and moves away from 3/2 as more orders are added. Under the owner's full-tower ruling the converged bond has no equilibrium at all.
2. **Consequence for d.** In this family the equilibrium separation is not set by the bond; a repulsive scale must come from outside the strand expansion (hard contact at d = 1 + range, Pauli/degeneracy pressure, or the unit eps = U-1 problem). The Ursell alternation does not supply it.
3. Premises (C(k,2) weights, sign (-1)^k) are named, not derived; weights 1 and k-1 show the same truncation drift, so the conclusion does not rest on the choice of weights.

## Not done / blocked
No Lean class; precision-gates not run (the probe is mpmath only). d is still asserted. What would move it: the contact-plus-Pauli pressure route needs the nucleon-to-pion mass ratio (an input) and the energy unit eps (U-1).
