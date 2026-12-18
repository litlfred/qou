# Preregistration: does a Hecke self-braiding (H) give the exclusion slot (I1)?

Written 2026-12-15 before any code in this directory ran. Thread "Rank tractable gaps in the
N-table top hierarchy"; owner card 15:45:44Z, verbatim option *"Yes: Lean for N68, probe for I1"*.
Exact arithmetic only (sympy over Q(q) and exact rationals); no measured value enters.

## Setting

Level space F, free of rank L, basis v_0..v_{L-1}, level m with weight d_m = q^{-(2m+1)}.
A braiding R̂ on F ⊗ F is *admissible* if it
- preserves the grading D ⊗ D (it maps v_i ⊗ v_j into the span of v_k ⊗ v_l with d_k d_l = d_i d_j, i.e. k + l = i + j),
- satisfies the braid relation on F^{⊗3}, and
- satisfies the Hecke relation (R̂ − q)(R̂ + q⁻¹) = 0 (principle H).

Exclusion on level m (I1 at m) means: every vector of the −q⁻¹ eigenspace has zero coefficient on v_m ⊗ v_m.

## Questions and predictions

- Q1. Does H alone force exclusion? **Predicted no.** The standard super Hecke symmetry of
  gl(L−1|1) (Jimbo/Manin, odd level m₀) is admissible, and on the odd level R̂(v ⊗ v) = −q⁻¹ v ⊗ v.
- Q2. L = 2, full exact solve of the admissible family. **Predicted:** two families up to
  rescaling of basis, the even standard (both levels in the q channel) and the super one (one level
  in the −q⁻¹ channel), plus possibly degenerate solutions with R̂ diagonal.
- Q3. Add the bi-rank condition "Λ³F = 0 for L = 2" (equivalently the antisymmetric channel has
  rank one, as N46/axiom 5 give for V). **Predicted:** exclusion then holds on both levels.
- Q4. L = 3 restricted to the multiparameter (diagonal-type) family: with the −q⁻¹ channel of rank
  L(L−1)/2, exclusion on every level. **Predicted yes.** A general L = 3 solve is attempted with a
  time limit; if it does not finish it is reported as not run.

## What would change the register

If Q3/Q4 hold, I1 reduces to H plus the even bi-rank (the row-cap / rank condition already used
for V), so N20's exclusion clause would rest on H. If Q1 fails (H alone forces exclusion), the
super example is wrong and the audit is corrected. Nothing is wired; no register row changes
without an owner card.
