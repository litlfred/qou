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

## Is the up coupling forced onto the second null line? (follow-up, same day)

No. Nothing on main forces it, so the step is free. Lean: `QOU/StandardModel/CkmFlipWeylCoset.lean`
(Mathlib only, no sorry). Throughout, q > 0 and q ≠ 1, so s² ≠ 1.

- `preserving_is_diagonal`: the invertible maps with Xᵀ E_s X = λ E_s are diagonal. They form a torus T
  whose eigenlines are the cup's two null lines.
- `reversing_is_antidiagonal`: the maps with Xᵀ E_s X = μ E_sᵀ are antidiagonal. This is the Weyl coset
  of T in its normaliser. So the premise says that the up/down flip lies in the Weyl coset.
- Free:
  - Main's only maps of the fibre are the Bring isometries, which act as 1 or σ. Both lie in T,
    including the weak-strand swap paired with orientation reversal (rem:ckm-bridge-one-no-go).
  - A torus flip gives no phase (`torus_flip_no_phase`).
  - A generic flip leaves the null lines (`generic_flip_off_null`).
  - The hop, positivity and orientation data allow all three cases.
- `weight_shift_is_lowering`: a one-unit weight shift is the nilpotent F. It is degenerate (μ = 0), so
  it is not the premise.
- **The statement that would settle it.** The cup, read as a map, is in the Weyl coset and sends e₁ to
  the second null line (`cup_map_in_weyl_coset`). At q = 1 it is ε = iσ₂, the map of the conjugate
  Higgs H̃ = iσ₂ H* in the up-type Yukawa Q̄_L Y_u H̃ u_R. Main already uses that Yukawa
  (intro-sm-26-parameters row 25; the operator exhaustion's Q_L H̃ u_R^c). So the premise would follow
  from the identification *the up/down flip on τ(V) is the Higgs conjugation H ↦ τ(coev)·H̄*. This is a
  modelling choice and is not adopted here. The premise wording is unchanged.
- Literature: automorphisms of the quantum plane at generic q (Alev–Chamarie, Comm. Algebra 20 (1992)).

## The Higgs-conjugation reading (2027-01-01)

Owner tap 2027-01-01 16:25:34Z, "Lean + audit only, keep premise": the reading is recorded as a stronger
candidate, and the premise wording is unchanged.

Lean: `QOU/StandardModel/CkmCupConjugationFlip.lean` (no sorry). Take the flip to be the negated cup
X = −E_s, the q-deformed iσ₂ of H̃ = iσ₂H*, with its sign being the orientation bit.
- `negCup_mirror`: Xᵀ E_s X = −s·E_sᵀ, so μ = −s ≠ 0.
- `negCup_gives_premise`: X is an instance of `VacuumOrientationReversalPremise`. So the reading implies
  the premise.
- `negCup_up_steps`: the up steps are i·s·c^u·φ_d. The reading fixes the up/down scale ratio at
  s = q⁻¹, which the premise leaves free. This has not been compared with data; preregister before any
  comparison.
- `negCup_classical`: at q = 1 the flip is J.

What the reading needs: main has no Higgs doublet as a vector in τ(V); the Higgs is σ₀⁸ and 4₁. So it
needs the identification "the down coupling lies along the Higgs direction in τ(V), and the up coupling
along its cup conjugate". Literature: Peskin–Schroeder §20.2 (H̃ in the Yukawa terms); Kassel, Quantum
Groups, Ch. VII (the weight-basis cup). No measured value enters.
