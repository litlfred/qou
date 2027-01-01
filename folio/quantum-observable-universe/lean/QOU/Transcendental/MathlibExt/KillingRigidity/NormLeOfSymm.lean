import QOU.Transcendental.MathlibExt.KillingRigidity.ExistsLowerBound

/-!
# Step 3 of 8: `norm_le_of_symm`

The overview is in `QOU.Transcendental.MathlibExt.KillingRigidity`.

Archimedean step: T3 `MathlibExt.LocalAction.norm_le_of_symm`
-/

namespace MathlibExt.LocalAction

open Filter Topology Metric

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  {T : H →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ} {C : ℝ}

/-- Koszul's argument: a symmetric bilinear map is bounded by the part of it that is symmetric for
the metric. -/
theorem norm_le_of_symm {g : E →L[ℝ] E →L[ℝ] ℝ} (hsymm : ∀ v w, g v w = g w v) {c N : ℝ}
    (hc : 0 < c)
    (hpos : ∀ w, c * ‖w‖ ^ 2 ≤ g w w) {S : E → E → E} (hS : ∀ z v, S z v = S v z)
    (hN : ∀ z v w, |g (S z v) w + g v (S z w)| ≤ N * ‖z‖ * ‖v‖ * ‖w‖) (z v : E) :
    ‖S z v‖ ≤ 3 * N / (2 * c) * ‖z‖ * ‖v‖ := by
  rcases (norm_nonneg (S z v)).eq_or_lt with h | h
  · have h1 := (abs_nonneg _).trans (hN z v z)
    rw [← h]
    by_cases hz : ‖z‖ = 0
    · rw [hz]; simp
    by_cases hv : ‖v‖ = 0
    · rw [hv]; simp
    have h2 : 0 ≤ N := by
      by_contra hN'
      have : 0 < ‖z‖ * ‖v‖ * ‖z‖ := by positivity
      nlinarith
    positivity
  set w := S z v with hw
  have h1 := (abs_le.mp (hN z v w)).2
  have h2 := (abs_le.mp (hN v z w)).2
  have h3 := (abs_le.mp (hN w z v)).1
  rw [hS v z, ← hw] at h2
  rw [← hw] at h1
  rw [hS w z, hS w v, hsymm _ v] at h3
  have h4 : 2 * (c * ‖w‖ ^ 2) ≤ 3 * N * ‖z‖ * ‖v‖ * ‖w‖ := by
    have := hpos w
    linarith
  have h5 : ‖w‖ * (2 * c) ≤ 3 * N * ‖z‖ * ‖v‖ :=
    le_of_mul_le_mul_right (by linarith [h4]) h
  calc ‖w‖ ≤ 3 * N * ‖z‖ * ‖v‖ / (2 * c) := (le_div_iff₀ (by positivity)).mpr h5
    _ = _ := by ring

end MathlibExt.LocalAction
