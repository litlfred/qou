import QOU.Transcendental.MathlibExt.QGamma.DifferentiableQGammaInv

/-!
# `QGamma`, step 10 of 16: `exists_bound_qGammaInv`

One archimedean step per module; the overview is in `QGamma.lean`.

Archimedean step: T1 exists_bound_qGammaInv
-/

set_option autoImplicit false

namespace MathlibExt.QGamma

open Filter Topology Complex MathlibExt.QEulerSeries

variable {q : ℝ}

/-- `1/Γ_q` is bounded on `1 ≤ re s`, by its values in modulus on the closed unit disc. -/
theorem exists_bound_qGammaInv (h0 : 0 < q) (h1 : q < 1) :
    ∃ C : ℝ, ∀ s : ℂ, 1 ≤ s.re → ‖qGammaInv q s‖ ≤ C := by
  obtain ⟨B, hB⟩ := (isCompact_closedBall (0 : ℂ) 1).exists_bound_of_continuousOn
    (differentiable_pochInf (norm_q_lt h0 h1)).continuous.continuousOn
  refine ⟨B / ‖pochInf (q : ℂ) q‖, fun s hs => ?_⟩
  have h2 : ‖((1 - q : ℝ) : ℂ) ^ (s - 1)‖ ≤ 1 := by
    rw [norm_cpow_eq_rpow_re_of_pos (by linarith)]
    exact Real.rpow_le_one (by linarith) (by linarith) (by simpa using hs)
  have h3 := hB ((q : ℂ) ^ s)
    (by simpa using (norm_cpow_q_lt h0 h1 (lt_of_lt_of_le one_pos hs)).le)
  rw [qGammaInv, norm_div, norm_mul]
  gcongr
  exact (mul_le_of_le_one_left (norm_nonneg _) h2).trans h3

end MathlibExt.QGamma
