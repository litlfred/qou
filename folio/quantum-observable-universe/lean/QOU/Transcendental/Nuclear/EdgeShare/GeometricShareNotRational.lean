import Mathlib.NumberTheory.Real.Irrational
import QOU.Transcendental.Nuclear.EdgeShare.ExponentIntegrality

/-!
# A geometric interpolation with an irrational fraction is no rational function

If the endpoints have different orders `α ≠ β` at `q = 0` (after `q = t^N`), then
`A^(1−φ) B^φ` with irrational `φ` is a rational function of `t = q^(1/N)` for no `N`.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Polynomial

/-- **No-go for a geometric interpolation with an irrational fraction.** Let the open and closed
endpoints have orders `α ≠ β` at `q = 0` after the substitution `q = t^N`
(`A (t^N) = t^α · gA t`, `B (t^N) = t^β · gB t`, `gA`, `gB` positive and continuous at `0⁺`).
If `φ` is irrational, `A^(1−φ) B^φ` is not a rational function of `t = q^(1/N)`. -/
theorem no_rational_share {N : ℕ} {α β : ℤ} (hαβ : α ≠ β) {φ : ℝ} (hφ : Irrational φ)
    {A B gA gB : ℝ → ℝ}
    (hA : ∀ t : ℝ, 0 < t → A (t ^ N) = t ^ α * gA t)
    (hB : ∀ t : ℝ, 0 < t → B (t ^ N) = t ^ β * gB t)
    (hgA : ∀ t : ℝ, 0 < t → 0 < gA t) (hgB : ∀ t : ℝ, 0 < t → 0 < gB t)
    (hgA0 : 0 < gA 0) (hgB0 : 0 < gB 0)
    (cA : ContinuousWithinAt gA (Set.Ioi 0) 0) (cB : ContinuousWithinAt gB (Set.Ioi 0) 0) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ t : ℝ, 0 < t →
      A (t ^ N) ^ (1 - φ) * B (t ^ N) ^ φ * Q.eval t = P.eval t := by
  rintro ⟨P, Q, hQ, hPQ⟩
  have hg : ContinuousWithinAt (fun t => gA t ^ (1 - φ) * gB t ^ φ) (Set.Ioi 0) 0 :=
    (cA.rpow_const (Or.inl hgA0.ne')).mul (cB.rpow_const (Or.inl hgB0.ne'))
  have hg0 : gA 0 ^ (1 - φ) * gB 0 ^ φ ≠ 0 :=
    (mul_pos (Real.rpow_pos_of_pos hgA0 _) (Real.rpow_pos_of_pos hgB0 _)).ne'
  obtain ⟨k, hk⟩ := exponent_int_of_eq_ratio (c := α * (1 - φ) + β * φ) hg hg0 hQ (by
    intro t ht
    rw [← hPQ t ht, hA t ht, hB t ht, ← Real.rpow_intCast, ← Real.rpow_intCast,
      Real.mul_rpow (Real.rpow_pos_of_pos ht _).le (hgA t ht).le,
      Real.mul_rpow (Real.rpow_pos_of_pos ht _).le (hgB t ht).le,
      ← Real.rpow_mul ht.le, ← Real.rpow_mul ht.le, Real.rpow_add ht]
    ring)
  apply hφ
  refine ⟨((k - α : ℤ) : ℚ) / ((β - α : ℤ) : ℚ), ?_⟩
  have hne : ((β : ℝ) - α) ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast hαβ.symm)
  push_cast
  rw [div_eq_iff hne]
  linear_combination -hk

end QOU.Nuclear.EdgeShareTraceNoGo
