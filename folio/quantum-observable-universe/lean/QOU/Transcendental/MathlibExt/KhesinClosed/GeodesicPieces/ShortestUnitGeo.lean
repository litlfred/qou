import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPieces.LintegralScaleTime

/-!
# Short pieces of shortest geodesics: `Shortest.unitGeo`

One step towards `exists_stay`; see `GeodesicPieces.lean`.

Archimedean step: T2 Shortest.unitGeo
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M} {c : ℝ → M} {x y : M}

/-- **A piece of a shortest curve, by arc length.** -/
theorem Shortest.unitGeo (hG : IsMetric G) (h : Shortest G c x y) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) {a b R : ℝ} (h0 : 0 ≤ a) (hab : a < b)
    (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ R)
    (hL : 0 < (curveLength G c).toReal) :
    ∃ u u' u'' : ℝ → R3, UnitGeo (chartMetric G k) R ((curveLength G c).toReal * (b - a)) u u' u'' ∧
      (∀ t ∈ Icc a b, k (c t) = u ((curveLength G c).toReal * (t - a))) ∧
      ∀ᵐ t : ℝ, t ∈ Icc a b → deriv (fun t => k (c t)) t =
        (curveLength G c).toReal • u' ((curveLength G c).toReal * (t - a)) := by
  obtain ⟨v, acc, hae, hd⟩ := geodesic_chart hG h hk hx h0 hab h1 fun t ht => (hs t ht).1
  set L := (curveLength G c).toReal
  let τ : ℝ → ℝ := fun σ => a + L⁻¹ * σ
  have hτ : MapsTo τ (Icc 0 (L * (b - a))) (Icc a b) := fun σ hσ => by
    have h2 : 0 ≤ L⁻¹ * σ := mul_nonneg (inv_pos.2 hL).le hσ.1
    have h3 : L⁻¹ * σ ≤ b - a := by rw [inv_mul_le_iff₀ hL]; exact hσ.2
    exact ⟨by simp only [τ]; linarith, by simp only [τ]; linarith⟩
  have hτL : ∀ t, τ (L * (t - a)) = t := fun t => by
    simp only [τ]; rw [← mul_assoc, inv_mul_cancel₀ hL.ne']; ring
  have hτd : ∀ σ S, HasDerivWithinAt τ L⁻¹ S σ := fun σ S => by
    have := (((hasDerivAt_id σ).const_mul L⁻¹).const_add a).hasDerivWithinAt (s := S)
    rwa [mul_one] at this
  refine ⟨fun σ => k (c (τ σ)), fun σ => L⁻¹ • v (τ σ), fun σ => L⁻¹ ^ 2 • acc (τ σ),
    ⟨fun σ hσ => ?_, fun σ hσ => ?_, fun σ hσ => (hs _ (hτ hσ)).2, fun σ hσ => ?_,
      fun σ hσ => geoEq_smul (hd _ (hτ hσ)).2.2.1 _⟩, fun t _ => ?_, ?_⟩
  · exact ((hd _ (hτ hσ)).1.scomp σ (hτd σ _) hτ)
  · have := ((hd _ (hτ hσ)).2.1.scomp σ (hτd σ _) hτ).const_smul L⁻¹
    rw [smul_smul, ← pow_two] at this
    exact this
  · simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]
    rw [(hd _ (hτ hσ)).2.2.2]; field_simp
  · beta_reduce; rw [hτL]
  · have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    have hb : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [hae, ha, hb] with t h2 h3 h4 ht
    rw [hτL, smul_smul, mul_inv_cancel₀ hL.ne', one_smul]
    exact h2 ⟨lt_of_le_of_ne ht.1 h3.symm, lt_of_le_of_ne ht.2 h4⟩

end

end MathlibExt.KhesinClosed
