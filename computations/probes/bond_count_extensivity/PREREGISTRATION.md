# Preregistration: bond-count extensivity identity (issue #12639, bean qou-8d6i)

Committed before `check.py` is run in the repository.

## Claim under test (an exact identity, not an empirical fit)

On `V = (C²)^{⊗A}` let `Ř_i` be the Jimbo R-matrix on strands `i, i+1`, normalised so that
`(Ř − q)(Ř + q⁻¹) = 0`. For a strand pair `(i, j)` with `i < j`, let `X_{ij}` be the braid conjugate of `Ř_i` by
`Ř_{i+1} ⋯ Ř_{j-1}`. For a bond set `E`, the average of `Σ_{e∈E} X_e` over the isospin-`T` Specht module
`S^λ`, `λ = (A/2 + T, A/2 − T)`, is predicted to be

    |E| · [ (q − q⁻¹)/2 + (q + q⁻¹)/2 · C(λ) / binom(A, 2) ],   C(λ) = A²/4 − A + T(T+1).

The trace on `S^λ` is the trace on the weight-`T` space minus the trace on the weight-`(T+1)` space, because
`Ř` commutes with `U_q(sl₂)`. The dimension `f^λ` is computed the same way.

## Grid (fixed in advance)

- `q = 11/10`. This is a generic rational, not a measured value.
- `A = 2, …, 8`, every allowed `T`.
- Bond sets: path (`A − 1` bonds), ring (`A` bonds), star (`A − 1` bonds, non-adjacent pairs).

## Pass rule

Every entry must agree exactly. The arithmetic uses `fractions.Fraction`, with no floating point. A single
mismatch refutes the identity, and `bond_average` in `QOU/Nuclear/BondCountExtensivity.lean` would then
be withdrawn.

## Decoy

The full twist (all pairs, `|E| = binom(A,2)`) is the control. It should give `C(λ)` growing like `A²`,
not `T(T+1)/A`. The probe prints `A · weight` for each bond set, and the all-pairs value grows with `A`.
