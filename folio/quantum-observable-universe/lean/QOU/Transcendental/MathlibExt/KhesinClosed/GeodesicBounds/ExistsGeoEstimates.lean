import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.GeoENeg
import MathlibExt.CurvePieces.Times

/-!
# Uniform bounds for the solutions of the geodesic equation: `exists_geo_estimates`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 exists_geo_estimates
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

section three

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

noncomputable local instance : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup

noncomputable local instance : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] E →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

/-- Bounds for the velocity and the acceleration, and for the difference of two accelerations. -/
theorem exists_geo_estimates {g : E → E →L[ℝ] E →L[ℝ] ℝ} (hg : ContDiff ℝ 2 g)
    (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ c G P : ℝ, 0 < c ∧ 1 ≤ G ∧ 0 ≤ P ∧ (∀ x v, ‖x‖ ≤ R → c * ‖v‖ ^ 2 ≤ g x v v) ∧
      (∀ x v, ‖x‖ ≤ R → g x v v ≤ G * ‖v‖ ^ 2) ∧
      (∀ x p, ‖x‖ ≤ R → g x p p = 1 → ‖p‖ ≤ P) ∧
      (∀ x y v, ‖x‖ ≤ R → ‖y‖ ≤ R → |g x v v - g y v v| ≤ G * ‖x - y‖ * ‖v‖ ^ 2) ∧
      (∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoE g x p a → ‖a‖ ≤ P) ∧
      ∀ x y p q a b, ‖x‖ ≤ R → ‖y‖ ≤ R → g x p p = 1 → g y q q = 1 → GeoE g x p a → GeoE g y q b →
        ‖a - b‖ ≤ P * (‖x - y‖ + ‖p - q‖) := by
  obtain ⟨c, hc, hlow⟩ := exists_lower hg.continuous hp R
  obtain ⟨L, hL, hL1, hL2⟩ := exists_lipschitz_ball (hg.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ 2))
      R
  obtain ⟨D, hD, hD1, hD2⟩ := exists_lipschitz_ball
    (hg.fderiv_right (m := 1) (by norm_num)) R
  let P : ℝ := 1 + 1 / c
  have hP : 1 ≤ P := by have : 0 ≤ 1 / c := by positivity
                        linarith
  have hv : ∀ x p, ‖x‖ ≤ R → g x p p = 1 → ‖p‖ ≤ P := fun x p hx h1 => by
    refine le_of_sq_le_sq ?_ (by linarith)
    have h2 := hlow x p hx
    rw [h1] at h2
    have h3 : ‖p‖ ^ 2 ≤ 1 / c := by rw [le_div_iff₀ hc]; linarith
    nlinarith
  let A : ℝ := 3 / 2 * (D * P ^ 2) / c
  have hA : 0 ≤ A := by positivity
  have ha : ∀ x p a, ‖x‖ ≤ R → g x p p = 1 → GeoE g x p a → ‖a‖ ≤ A := fun x p a hx h1 h2 => by
    refine le_of_sq_le_mul hc (by positivity) (norm_nonneg _) ((hlow x a hx).trans ?_)
    have hpP := hv x p hx h1
    have t : ∀ u v w : E, |fderiv ℝ g x u v w| ≤ D * ‖u‖ * ‖v‖ * ‖w‖ := fun u v w =>
      (three_le _ u v w).trans (by gcongr; exact hD1 x hx)
    have t1 : |fderiv ℝ g x a p p| ≤ D * P ^ 2 * ‖a‖ := (t a p p).trans (by
      calc _ ≤ D * ‖a‖ * P * P := by gcongr
        _ = _ := by ring)
    have t2 : |fderiv ℝ g x p p a| ≤ D * P ^ 2 * ‖a‖ := (t p p a).trans (by
      calc _ ≤ D * P * P * ‖a‖ := by gcongr
        _ = _ := by ring)
    rw [h2 a]
    linarith [le_abs_self (fderiv ℝ g x a p p), neg_abs_le (fderiv ℝ g x p p a)]
  let N : ℝ := (3 / 2 * (D * P ^ 2 + 2 * D * P) + L * A) / c
  have hN : 0 ≤ N := by positivity
  refine ⟨c, 1 + L, P + A + N, hc, by linarith, by positivity, hlow, fun x v hx => ?_,
    fun x p hx h1 => (hv x p hx h1).trans (by linarith), fun x y v hx hy => ?_,
    fun x p a hx h1 h2 => (ha x p a hx h1 h2).trans (by linarith),
    fun x y p q a b hx hy h1 h2 h3 h4 => ?_⟩
  · refine (le_abs_self _).trans ((two_le (g x) v v).trans ?_)
    calc _ = ‖g x‖ * ‖v‖ ^ 2 := by ring
      _ ≤ _ := by gcongr; linarith [hL1 x hx]
  · have e : g x v v - g y v v = (g x - g y) v v := by simp
    rw [e]
    refine (two_le _ v v).trans ?_
    calc _ = ‖g x - g y‖ * ‖v‖ ^ 2 := by ring
      _ ≤ _ := by
        gcongr
        exact (hL2 x y hx hy).trans (by gcongr; linarith)
  · set z := a - b with hz
    set d := ‖x - y‖
    set e := ‖p - q‖
    have hd : 0 ≤ d := norm_nonneg _
    have he : 0 ≤ e := norm_nonneg _
    have hs := three_sub_le hD (hD2 x y hx hy) (hD1 y hy) (hv x p hx h1) (hv y q hy h2) le_rfl z
    have hb := ha y q b hy h2 h4
    have k1 : g x z z = (1 / 2) * (fderiv ℝ g x z p p - fderiv ℝ g y z q q) -
        (fderiv ℝ g x p p z - fderiv ℝ g y q q z) - (g x - g y) b z := by
      have := h3 z; have := h4 z
      have k : g x z z = g x a z - g x b z := by
        rw [← ContinuousLinearMap.sub_apply, ← map_sub]
      rw [k]; simp only [ContinuousLinearMap.sub_apply]; linarith
    have k2 : |(g x - g y) b z| ≤ L * d * A * ‖z‖ := (two_le _ b z).trans (by
      gcongr; exact hL2 x y hx hy)
    have k3 : ‖z‖ ≤ (3 / 2 * (D * P ^ 2 * d + 2 * D * P * e) + L * d * A) / c := by
      refine le_of_sq_le_mul hc (by positivity) (norm_nonneg _) ((hlow x z hx).trans ?_)
      rw [k1]
      have := abs_le.1 hs.1
      have := abs_le.1 hs.2
      have := abs_le.1 k2
      linarith
    refine k3.trans ?_
    calc _ ≤ (3 / 2 * (D * P ^ 2 + 2 * D * P) + L * A) * (d + e) / c := by
          gcongr
          have : 0 ≤ D * P ^ 2 * e := by positivity
          have : 0 ≤ D * P * d := by positivity
          have : 0 ≤ L * A * e := by positivity
          linarith
      _ = N * (d + e) := by simp only [N]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) (by positivity)

end three

end general

end MathlibExt.KhesinClosed
