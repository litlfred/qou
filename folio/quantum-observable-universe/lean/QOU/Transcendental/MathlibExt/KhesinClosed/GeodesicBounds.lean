import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.ExistsGeoBounds

/-!
# Uniform bounds for the solutions of the geodesic equation

In a ball of `ℝ³`, the solutions of the geodesic equation with unit speed have bounded velocities
and accelerations, and the difference of the accelerations of two solutions is bounded by the
differences of the positions and of the velocities, also after a reversal of one of them
(`exists_geo_bounds`). With `lintegral_two_curves` this bounds the absolute Gauss integral of two
short geodesics (`lintegral_two_geodesics`).

Archimedean step: T3 lintegral_two_geodesics
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

/-- A solution of the geodesic equation with unit speed, in a ball. -/
structure UnitGeo (g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ) (R L : ℝ)
    (u u' u'' : ℝ → Fin 3 → ℝ) : Prop where
  du : ∀ s ∈ Icc 0 L, HasDerivWithinAt u (u' s) (Icc 0 L) s
  du' : ∀ s ∈ Icc 0 L, HasDerivWithinAt u' (u'' s) (Icc 0 L) s
  ball : ∀ s ∈ Icc 0 L, ‖u s‖ ≤ R
  unit : ∀ s ∈ Icc 0 L, g (u s) (u' s) (u' s) = 1
  geo : ∀ s ∈ Icc 0 L, GeoEq g (u s) (u' s) (u'' s)

/-- **The absolute Gauss integral of two short geodesics that do not meet is bounded.** -/
theorem lintegral_two_geodesics {g : (Fin 3 → ℝ) → (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ) →L[ℝ] ℝ}
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v)
    (R : ℝ) : ∃ δ K : ℝ, ∃ C : ℝ≥0∞, 0 < δ ∧ 1 ≤ K ∧ C ≠ ⊤ ∧
      (∀ (L : ℝ) (u u' u'' : ℝ → Fin 3 → ℝ), UnitGeo g R L u u' u'' → Tame K L u u' u'') ∧
      ∀ (L₁ L₂ : ℝ) (u u' u'' v v' v'' : ℝ → Fin 3 → ℝ), 0 ≤ L₁ → 0 ≤ L₂ → L₁ ≤ δ → L₂ ≤ δ →
        UnitGeo g R L₁ u u' u'' → UnitGeo g R L₂ v v' v'' →
        (∀ s ∈ Icc 0 L₁, ∀ t ∈ Icc 0 L₂, u s ≠ v t) →
        ∫⁻ s in Icc 0 L₁, ∫⁻ t in Icc 0 L₂, ‖gauss (u s) (v t) (u' s) (v' t)‖ₑ ≤ C := by
  obtain ⟨c, K, hc, hc1, hK, h1, h2⟩ := exists_geo_bounds hg hs hp R
  obtain ⟨C, hC, h⟩ := lintegral_two_curves hc hc1 hK
  have ht : ∀ (L : ℝ) (u u' u'' : ℝ → Fin 3 → ℝ), UnitGeo g R L u u' u'' → Tame K L u u' u'' :=
    fun L u u' u'' hu => ⟨hu.du, hu.du', fun s hs => (h1 _ _ _ (hu.ball s hs) (hu.unit s hs)
      (hu.geo s hs)).1, fun s hs => (h1 _ _ _ (hu.ball s hs) (hu.unit s hs) (hu.geo s hs)).2⟩
  refine ⟨shortTime c K, K, C, (slope_spec hc hc1 hK).2.2.2.1, hK, hC, ht,
    fun L₁ L₂ u u' u'' v v' v'' h0 h0' hL hL' hu hv ha => h L₁ L₂ u u' u'' v v' v'' h0 h0' hL hL'
      (ht _ _ _ _ hu) (ht _ _ _ _ hv) fun s hs t ht => ?_⟩
  obtain ⟨a1, a2⟩ := h2 _ _ _ _ _ _ (hu.ball s hs) (hv.ball t ht) (hu.unit s hs) (hv.unit t ht)
    (hu.geo s hs) (hv.geo t ht)
  exact ⟨ha s hs t ht, a1, a2⟩

end MathlibExt.KhesinClosed
