# SU(4) product state sum: factorisation and class-pair mixture weights (2026-12-05)

Issue #11902; follows PR #11928. Blind: no measured value enters.

## Results
* **Derived (conditional on one input).** `stateSum_factorises`: a sum over product labels (a,b) with product weights f(a)g(b) is (sum f)(sum g). So the spin x isospin state sum factorises exactly **if** the per-edge weight (the 6j symbol of the product category) is the product of the two 6j symbols. That input is the standard Deligne-product property; it is assumed here, not re-derived.
* **Derived.** A class pair is a pure tensor across the spin and isospin factors, so its (S,T) weights are products of the factor weights (`joint`, `joint_sum_one`):
  * spin-only difference: (S,T) = (0,1) and (1,1) each 1/2, others 0;
  * isospin-only difference: (1,0) and (1,1) each 1/2 (same argument, symmetric);
  * both differ: all four sectors 1/4.
* Lean: `QOU/Nuclear/ProductStateSumFactorises.lean`, lean-direct clean.

## Not settled
* How the (S,T) weights enter an edge weight (which 6j value goes on a class pair) is still Open. The mixture above is the content of the state, not a weight rule.
* Dirac operator: no concrete way in found for the quartet; not used. SU_q(2) block eigenspaces: used. Duality, step equations: not applicable.

No production row changed.
