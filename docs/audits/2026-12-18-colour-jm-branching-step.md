# The Jucys–Murphy branching step, ring-first (2026-12-18)

Thread: "Close colour k≥2 in the mass tower". Follows #15551 (any-shape cable cut) and
#15567 (intertwiner block units). Carl tapped "PR, then spectral theorem" and then
"PR now, keep going".

Lean: `QOU/MassTheory/MTower/CableJMSpectrumStep.lean`, `QOU/MassTheory/MTower/CableJMBranching.lean`.

## What is proved (CommRing, units as `x*y = 1` or `IsUnit`, no matrices, stage 2)

Setting `s² = (q − q⁻¹)s + 1`, `L' = sLs`, `LL' = L'L`, a corner `f` commuting with `s`, `L`, `L'`
on which `nodal(L) f = 0` (unit node differences).

- `phi_sq_factor`: `Φ² = −(L − q²L')(L − q⁻²L')` for `Φ = s(L − L') + (q − q⁻¹)L'`.
- `spectrum_bound`: `Q(L')(L − q²L')(L − q⁻²L') f = 0`.
- `eq_zero_of_diag`: a vector with `L = L' = α` in the corner is zero.
- `s_mul_of_row` / `s_mul_of_col`: on `(α, q^{±2}α)` with the swapped value off the spectrum,
  `s` acts by `q` / `−q⁻¹`.
- `eq_zero_of_row_col`: braid relation + `s₁ε = qε` + `s₂ε = −q⁻¹ε` ⇒ `ε = 0` (`q + q⁻¹` unit).
- Ring Lagrange components (`lagPoly`, `sum_lagPoly`, `eigen_lag`, `lag_mul_lag`).
- `step_nodal`: on `e = ℓ_a(L) f`, `L'` is killed by the old nodes and `q^{±2} r_a`.
- `step_diag_zero`: the `L' = r_a` component of `e` is zero.

In content language: on the block where the last box has content `c`, the next box has an
addable content of the smaller shape other than `c`, or `c ± 1`.

## Still to do

Induction over standard tableaux removing non-addable `c ± 1` (Okounkov–Vershik: between two
equal contents both neighbours occur), completeness of `π_T`, and primitivity of `π_T`.

## Literature

- A. Okounkov, A. Vershik, A new approach to the representation theory of the symmetric
  groups, Selecta Math. (N.S.) 2 (1996) 581–605.
- A. Ram, Affine Hecke algebras and generalized standard Young tableaux, J. Algebra 260
  (2003) 367–415.
- A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group, AMS
  University Lecture Series 15 (1999), ch. 3.
