import QOU.Transcendental.MathlibExt.StokesLie.Pure.SolvesNormLeBack

/-!
# Solutions of a pure equation on a sector: `theta_back`

A step of `Pure`.

Archimedean step: T2 theta_back
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

theorem theta_back {q : ℂˣ} {Θ : ℂ → ℂ} (hΘ : IsTheta q Θ) (c z : ℂˣ) (m : ℕ) :
    ‖Θ ((back q m z : ℂˣ) / c)‖ * spiralProd q z m = ‖(c : ℂ)‖ ^ m * ‖Θ (z / c)‖ := by
  induction m with
  | zero => simp [back_zero, spiralProd]
  | succ m ih =>
    have hc : 0 < ‖(c : ℂ)‖ := norm_pos_iff.2 c.ne_zero
    have h1 := hΘ.shift ((back q (m + 1) z : ℂˣ) / c) (div_ne_zero (Units.ne_zero _) c.ne_zero)
    rw [← mul_div_assoc, ← Units.val_mul, back_succ] at h1
    have h2 : ‖Θ ((back q m z : ℂˣ) / c)‖ * ‖(c : ℂ)‖ =
        ‖((back q (m + 1) z : ℂˣ) : ℂ)‖ * ‖Θ ((back q (m + 1) z : ℂˣ) / c)‖ := by
      rw [h1, norm_mul, norm_div]
      rw [mul_right_comm, div_mul_cancel₀ _ hc.ne']
    rw [spiralProd_succ, pow_succ, mul_right_comm _ ‖(c : ℂ)‖, ← ih]
    linear_combination -(spiralProd q z m) * h2

end MathlibExt.StokesLie
