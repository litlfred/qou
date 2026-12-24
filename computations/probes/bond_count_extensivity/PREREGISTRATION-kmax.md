# Preregistration: does the confinement truncation k_max stay bounded on the ruled nucleus word? (issue #12639, gap G5)

Committed before `kmax_ruled_word.py` is run. Scope (a): diagnostic, nothing is wired, and no measured value is used.

## Reading of k_max (stated before the run)

`def:confinement-level` sets `k_max(K, q)` to the largest `k` such that the Hecke normal form of `K` needs a block
`λ ⊢ k`. The precise reading used here is the **parabolic support**. Write `x = Σ_w c_w T_w ∈ H_n(q)`. The smallest
standard parabolic subalgebra containing `x` is `H_J`, where `J` is the set of simple reflections in the supports of
the `w` with `c_w ≠ 0`. Then `H_J ≅ ⊗ H_{b_i}` over the connected components of `J`, and `x` needs blocks of size at
most `k_par(x) = max b_i`.

## Word

This is the ruled nucleus word of `QOU/Nuclear/RuledAtomWord14C.lean`. With `V(s) = σ_s σ_{s+1}⁻¹`, each nucleon
block `k` carries `V(3k)³`, and each bond between blocks `k` and `k+1` carries `V(3k+2)³`. It has `n = 3A` strands.

## Predictions

- K1: for the single nucleon (`A = 1`), `k_par = 3`.
- K2: for `A = 2, 3`, `k_par = 3A = n`. The support of the chain is connected, so `k_max` grows with `A`
  and the confinement truncation does **not** supply bounded coordination for this word.
- K3: the reason is the Demazure (0-Hecke) product of the letters. Its coefficient is a nonzero Laurent monomial,
  and its support is the set of all letters. The probe checks that the Demazure product appears with a nonzero
  coefficient.

## Arithmetic

The Hecke algebra uses the quadratic relation `T² = (q − q⁻¹)T + 1`. Coefficients are computed exactly modulo the
prime `p = 2³¹ − 1` at the integer point `q = 11`. A coefficient that is nonzero mod `p` at `q = 11` is a nonzero
Laurent polynomial, so a nonzero test is a certificate. A zero is reported as "zero mod p", not as proved zero.
`A = 1, 2` are also computed over `Q` with `q = 11/10` as a cross-check.
