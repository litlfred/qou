# Preregistration: Gibbs vertex state and the two-leg premise across open gaps (scope a, nothing wired)

Written 2026-12-06 before the probe was run. No measured value enters any check. Exact arithmetic (sympy, symbolic q).
Premise P2L (owner, 2026-12-06): the weak vertex sits on two legs because the weak rep is two-dimensional.
Reading tested: a charged-current vertex is an element of End(V) = V (x) V*, so it has two legs (one in, one out) for any V, and W+- = E, F is the
extremal (top weight) vector of the adjoint triplet inside End(V). Gibbs state on V from K = q^H; on V* it is the state of the dual rep (K acts as K^-1).
o = tanh(ln q) = (q^2-1)/(q^2+1).

## Predictions (each can fail)
- T1 Charged current E = e1 (x) e2* : uniform/Gibbs ratio = (1+o)^-2 exactly. Decoys: neutral (zero weight) operator H gives 1/(1-o^2), not (1+o)^-2;
  spin-1 rep (d=3) extremal E gives ([3]/(3 q^2))^2, not (1+o)^-2 (so the base depends on d, the exponent 2 does not); state K^2 gives a different ratio.
  If the d=3 exponent were d^2 or d the ratio would not be a square: check it is a square of the per-leg ratio.
- T2 Edge-share jump 1/2 -> z_D. Expected FAIL: z_D/(1/2) = q (1+o) (exact), so Gibbs per-leg ratio supplies (1+o) only; the leftover q is the braiding eigenvalue.
  Decoys: no integer k with (1+o)^k = 2 z_D at generic q (k=1,2,3 tested).
- T3 Rank-r Markov property (N34): for the sl_r fundamental with Hecke Ř (eigenvalues q, -1/q), the partial quantum trace Tr_2[(1 (x) D) Ř] is a scalar only for the
  pivotal D; value z_r. Expected r=2 gives z_D = q^3/(q^2+1). Decoys: uniform D, D^2. Records the r=3 value; if a per-rep pivotal state gives a scalar for each r
  then "one ruled trace cannot give both ranks" (N34 audit) is evaded by letting each rep carry its own pivotal state (no claim that this is the corpus's trace).
- T4 N33 sign: Markov scalar with Ř^-1 needs D = K^-1 (pivotal flips with braid sign). Expected: confirmed.
- T5 N15: Gibbs state on V1 (p+ = q/[2], p- = 1/(q[2])) is not tracial; the tracial value 1/2 is recovered only at q=1. Expected: p+ + p- = 1, p+ != 1/2 for q != 1.

## Null rule
A prediction counts as supported only if decoys behave as stated. T2 is expected negative; a positive T2 would be a surprise and gets re-checked before reporting.
