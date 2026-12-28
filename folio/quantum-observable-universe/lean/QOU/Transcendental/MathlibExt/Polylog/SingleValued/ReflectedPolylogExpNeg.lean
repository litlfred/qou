import QOU.Transcendental.MathlibExt.Polylog.SingleValued.ReflectedPolylogInv

/-!
# `SingleValued`, `reflectedPolylog_exp_neg`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 reflectedPolylog_exp_neg
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- Along a ray the reflected function is even in `t`. -/
theorem reflectedPolylog_exp_neg (n : ℕ) (c : ℕ → ℝ) {u : ℂ} (hu : ‖u‖ = 1) (t : ℝ) :
    reflectedPolylog n c (Complex.exp ((-t : ℝ) : ℂ) * u) = reflectedPolylog n c (Complex.exp t * u) := by
  have hu0 : u ≠ 0 := by rintro rfl; simp at hu
  have h1 : Complex.exp ((-t : ℝ) : ℂ) * u = starRingEnd ℂ (Complex.exp t * u)⁻¹ := by
    have : starRingEnd ℂ u⁻¹ = u := by rw [inv_def, normSq_eq_norm_sq, hu]; simp
    rw [mul_inv, map_mul, this, ← Complex.exp_neg, ← Complex.exp_conj]
    simp
  have hs : ((-1 : ℝ) ^ (n + 1)) * (-1) ^ (n + 1) = 1 := by rw [← mul_pow]; simp
  have h2 : ∀ w, reflectedPolylog n c (starRingEnd ℂ w) = (-1) ^ (n + 1) * reflectedPolylog n c w := fun w => by
    simp only [reflectedPolylog, RCLike.norm_conj, ← map_inv₀, correctedPolylog_conj]
    split_ifs <;> rfl
  rw [h1, h2, reflectedPolylog_inv n c (mul_ne_zero (Complex.exp_ne_zero _) hu0), ← mul_assoc, hs, one_mul]

end Polylog
