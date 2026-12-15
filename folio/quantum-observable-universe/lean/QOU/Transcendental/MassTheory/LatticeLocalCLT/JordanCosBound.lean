import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# `LatticeLocalCLT`, step 2 of 11: `π² (1 − cos x) ≥ 2x²` on `[−π, π]`

The overview is in `LatticeLocalCLT.lean`.

`1 − cos x = 2 sin²(x/2)` and Jordan's inequality `sin y ≥ (2/π) y` on `[0, π/2]`
(Mathlib's `Real.mul_le_sin`) give `1 − cos x ≥ 2x²/π²` for `|x| ≤ π`. This is the lower
half of the Gaussian sandwich: it makes `exp(−(4/π²)u²)` dominate the rescaled integrand.

Archimedean step: T3 one_sub_cos_ge
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace LatticeLocalCLT

open Real

/-- **Jordan bound.** `2x² ≤ π² (1 − cos x)` for `|x| ≤ π`. -/
theorem one_sub_cos_ge (x : ℝ) (hx : |x| ≤ π) : 2 * x ^ 2 ≤ π ^ 2 * (1 - cos x) := by
  have hpi := pi_pos
  have hc : cos x = 1 - 2 * sin (x / 2) ^ 2 := by
    have h2 : cos x = cos (2 * (x / 2)) := by ring_nf
    rw [h2, cos_two_mul, ← sin_sq_add_cos_sq (x / 2)]; ring
  have hy : |x / 2| ≤ π / 2 := by rw [abs_div, abs_two]; linarith
  have hj : 2 / π * |x / 2| ≤ sin |x / 2| := mul_le_sin (abs_nonneg _) hy
  have hs : sin |x / 2| ^ 2 = sin (x / 2) ^ 2 := by
    rcases abs_cases (x / 2) with ⟨h, _⟩ | ⟨h, _⟩ <;> simp [h, sin_neg]
  have hsq : (2 / π * |x / 2|) ^ 2 ≤ sin (x / 2) ^ 2 := by
    rw [← hs]; exact pow_le_pow_left₀ (by positivity) hj 2
  have hab : (2 / π * |x / 2|) ^ 2 = x ^ 2 / π ^ 2 := by
    rw [mul_pow, sq_abs]; field_simp
  rw [hab] at hsq
  rw [hc]
  have : x ^ 2 ≤ π ^ 2 * sin (x / 2) ^ 2 := by
    rw [div_le_iff₀ (by positivity)] at hsq; linarith
  nlinarith

end LatticeLocalCLT
end QOU.Archimedean
