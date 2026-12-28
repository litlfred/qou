import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ExistsGeoEstimates

/-!
# Uniform bounds for the solutions of the geodesic equation: `exists_geo_bounds`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 exists_geo_bounds
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

/-- **Uniform bounds for unit speed solutions of the geodesic equation in a ball.** -/
theorem exists_geo_bounds {g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ}
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v)
    (R : ℝ) : ∃ c K : ℝ, 0 < c ∧ c ≤ 1 ∧ 1 ≤ K ∧
      (∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoEq g x p a → ‖p‖ ≤ K ∧ ‖a‖ ≤ K) ∧
      ∀ x y p q a b, ‖x‖ ≤ R → ‖y‖ ≤ R → g x p p = 1 → g y q q = 1 → GeoEq g x p a →
        GeoEq g y q b → Compar c K ‖x - y‖ p q ∧ ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
          ‖a - b‖ ≤ K * (‖x - y‖ + ‖p - ε • q‖) := by
  obtain ⟨c, G, P, hc, hG, hP, h1, h2, h3, h4, h5, h6⟩ := exists_geo_estimates hg hp R
  have hG0 : 0 < G := by linarith
  have k1 : min 1 (c / G) ≤ c := (min_le_right _ _).trans (div_le_self hc.le hG)
  have hK1 : 1 ≤ G * (1 + P ^ 2) + P := by nlinarith [sq_nonneg P]
  have hK2 : G ≤ G * (1 + P ^ 2) + P := by nlinarith [mul_nonneg hG0.le (sq_nonneg P)]
  have hK3 : P ≤ G * (1 + P ^ 2) + P := by nlinarith [mul_nonneg hG0.le (sq_nonneg P)]
  have hK4 : G * P ^ 2 ≤ G * (1 + P ^ 2) + P := by nlinarith
  refine ⟨min 1 (c / G), G * (1 + P ^ 2) + P, by positivity, min_le_left _ _, hK1,
    fun x p a hx hu he => ⟨(h3 x p hx hu).trans hK3, (h5 x p a hx hu he).trans hK3⟩,
    fun x y p q a b hx hy hu hu' he he' => ⟨?_, fun ε hε => ?_⟩⟩
  · refine ⟨(ContinuousLinearMap.coeLM ℝ).comp (g x : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ),
      hs x p q, fun v => ?_, fun v => ?_, ?_, ?_, ?_⟩
    · exact (by gcongr : _ ≤ c * ‖v‖ ^ 2).trans (h1 x v hx)
    · exact (h2 x v hx).trans (by gcongr)
    · exact (min_le_left _ _).trans hu.ge
    · refine (min_le_right _ _).trans ?_
      have a1 := h2 y q hy
      rw [hu'] at a1
      refine le_trans ?_ (h1 x q hx)
      rw [div_le_iff₀ hG0]
      nlinarith
    · have a1 := h4 x y q hx hy
      have a2 := h3 y q hy hu'
      change |g x p p - g x q q| ≤ _
      rw [hu.trans hu'.symm, abs_sub_comm]
      refine a1.trans ?_
      calc _ ≤ G * ‖x - y‖ * P ^ 2 := by gcongr
        _ = G * P ^ 2 * ‖x - y‖ := by ring
        _ ≤ _ := by gcongr
  · have e1 : g y (ε • q) (ε • q) = 1 := by rcases hε with rfl | rfl <;> simp [hu']
    exact (h6 x y p (ε • q) a b hx hy hu e1 he (GeoE.neg he' hε)).trans (by gcongr)

end MathlibExt.KhesinClosed
