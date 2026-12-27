# Does the categorical Laplace transform turn a product on `End(A)` into the pointwise product?

Bean `qou-w7qw`, on `conj:categorical-laplace-monoidal`: `L[f ⋆_q g](s) = L[f](s) L[g](s)`, with `⋆_q` the product on `End_C(A)` dual to the coproduct `Δ_q`.

**Answer.** Not in finite rank. If the trace pairing on `End(A)` is nondegenerate, such a product exists only when the generator `X` is zero. The identity is true on the dual of the coalgebra, which is larger than `End(A)`.

Lean, over commutative rings, no measured value: `folio/quantum-observable-universe/lean/QOU/Core/LaplaceProductObstruction.lean`. No paper text was changed.

## 1. What was already on main

Pull requests 16125 and 16147 are both merged (2026-12-20). They replace the old Lean structure by Mathlib's group algebra `R[G]`, with the ordinary convolution and a character as the exponential. That transform is multiplicative, because an algebra map is. It has no `q`-exponential, no trace and no product on `End(A)`, so it does not decide this conjecture.

## 2. The setting

As in `prop:categorical-laplace-exists`, the transform of `f` is the power series `Σ (-1)ⁿ eₙ tr(Xⁿ f) sⁿ`, with `eₙ = 1/[n]_q!`. So it depends on `f` only through the moments `tr(Xⁿ f)`. The one property of `q` that is used is the grouplike property `e_{i+j} [i+j choose i]_q = e_i e_j`, proved in `prop:q-exponential-exists`. The result does not depend on the deformation; it is the same at `q = 1`.

## 3. What is proved

**Only one candidate.** `L[h] = L[f] L[g]` holds if and only if, for every `n`,

`tr(Xⁿ h) = Σ_{i+j=n} [n choose i]_q tr(Xⁱ f) tr(Xʲ g)` (`laplace_mul_iff`).

This is what "dual to `Δ_q`" means. The question is whether such an `h` exists in `End(A)`.

**The obstruction.** Let `R` have no zero divisors. Let `X` satisfy a monic polynomial of degree `N`. By Cayley–Hamilton this holds for every endomorphism of a finitely generated module.

1. The moments of any `f` then satisfy a linear recurrence of length `N`. So a transform whose first `N` coefficients vanish is zero.
2. If a product `⋆` as wanted exists, then `L[f] (L[f] - tr f)^N` is again the transform of an endomorphism. It is divisible by `s^N`, so it is zero.
3. Power series over `R` have no zero divisors, so `L[f]` is the constant `tr f`. Hence `tr(Xⁿ f) = 0` for all `n ≥ 1` and all `f` (`moments_vanish`).
4. If the trace pairing is nondegenerate, `X = 0` (`generator_eq_zero`).

No property of `⋆` was used, not even linearity. The unit coefficients `eₙ` only have to be nonzero.

**An explicit failure.** Take rank one, `f = g = 1` and `X = x ≠ 0`. The constant term forces `h = 1`, and the linear term then says `x = 2x` (`rank_one_fails`).

**What is true.** On all sequences of moments, which is the full dual of the coalgebra, the dual product is defined and `L` is multiplicative (`dualLaplace_mul`). It is a bijection onto power series (`dualLaplace_bijective`). `End(A)` maps to this dual by `f ↦ (tr(Xⁿ f))ₙ`, and the image is not closed under the product unless it consists of constants.

## 4. Limits

- `End(A)` of finite rank is the case where the ordinary trace exists. In a rigid category where `X` satisfies no monic polynomial, the obstruction does not apply, and `laplace_mul_iff` says what has to be checked.
- When `X` is diagonal with eigenvalues `λ` the transform is a finite sum of exponentials `exp_q(-λ s)`. Products of exponentials lead to new exponents, and this is what leaves `End(A)`.

## 5. Proposed text (needs litlfred's approval)

1. Replace the conjecture by a proposition: the transform on the dual of `H_q` is a ring isomorphism onto power series in `s`, and `End(A)` maps into that dual.
2. Add the obstruction as a second part: in finite rank no product on `End(A)` does this unless `X = 0`.
3. Correct the blocks that use the conjecture: `categorical-laplace-transform-unique`, `categorical-laplace-transform-exists-proof`, `categorical-fourier-transform` with its `exists` and `unique` blocks, and `gb-depth-period-correspondence`.

## 6. Literature

- The dual of a coalgebra is an algebra under convolution: M. Sweedler, *Hopf Algebras*, 1969. Standard, cited from memory.
- That grouplike elements give algebra maps on the dual is in C. Kassel, *Quantum Groups*, chapter III. Not reread.
- I did not find the obstruction stated in the repository. The argument is elementary, and I do not claim it is new.
