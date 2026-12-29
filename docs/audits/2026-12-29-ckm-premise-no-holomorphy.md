# The Hodge-dual CKM premise needs no holomorphy (2026-12-29)

Block: `conj:ckm-hodge-dual-coupling`. Bean qou-jyhx. Owner tap 2026-12-29 08:10:20Z, "Lean + audit PR,
drop clause".

## Literature

The symmetric part of a non-degenerate non-symmetric 2×2 form E_s = (0, 1; −s, 0) is a hyperbolic
form whose null cone is two lines. This is standard linear algebra. The weight-basis cap
antidiag(1, −q⁻¹) of U_q(sl₂) is in Kassel, *Quantum Groups* (GTM 155), Ch. VI–VII. The purely imaginary
nearest-neighbour phase is prior art (Fritzsch–Xing 2000), as the block already cites.

## Result

The premise asked the up/down flip X to be holomorphic (XJ = JX) and to reverse the vacuum algebra
(Xᵀ E_s X = μ E_sᵀ). The up steps are X(x, 0), so they read only the first column of X. The (1,1)
entry of Xᵀ E_s X is (1 − s) X₁₁ X₂₁, the cup of X e₁ with itself. The (1,1) entry of μ E_sᵀ is 0.
So for s ≠ 1 and X₂₁ ≠ 0 (the existing sign field), X₁₁ = 0, and the up steps are purely imaginary.
Holomorphy is not used.

Symmetric reading: for s ≠ 1 the null lines of v ↦ vᵀ E_s v = (1 − s) x y are the two axes, which are
fixed by the cup and are the σ-eigenlines. The premise puts the down coupling on one null line and the
up coupling on the other. At q = 1 every vector is null.

Lean, `QOU/StandardModel/CkmMirrorNullLine.lean` (no sorry, no new axioms):
- `cup_self`, `cup_null_iff`, `mirror_first_column_null`, `mirror_gives_imaginary_up_step`,
  `mirror_e11_eq_zero`.
- `VacuumOrientationReversalPremise` (zero instances): the old class without `holomorphic` and without
  the unused real structure. The mirror scalar is required non-zero (μ ≠ 0).
- `orientation_reversal_sigma_odd`: with μ ≠ 0 the flip is antidiagonal, i.e. odd under σ₀ = diag(1, −1),
  again without holomorphy.
- `vacuum_orientation_reversal_gives_phase_shape`: the same phase shape as before.
- `vacuumMirrorCoupling_gives_orientationReversal`: the old premise implies the new one.
- `orientationReversal_witness_nonholomorphic`: X = (0, 2; 1, 0) over ℤ satisfies the new premise and
  is not holomorphic, so the new premise is strictly weaker.

## What stays open

Why the up coupling lies on the second null line of the cup (bean qou-jyhx). The magnitudes,
J_CKM ≠ 0 and κ are unaffected. No measured value enters.

## Review

The first independent review (2026-12-29) failed the block on four points. All four are fixed:
1. A sentence claimed the premise was equivalent to the holomorphic orientation-odd form. It now says
   only the holomorphic strengthening is equivalent.
2. The narrative's non-zero condition is now in the Lean as μ ≠ 0.
3. The block Lean header has been restated around the new class.
4. "q ≠ ±1" now reads "q > 0, q ≠ 1", which matches the Lean.
