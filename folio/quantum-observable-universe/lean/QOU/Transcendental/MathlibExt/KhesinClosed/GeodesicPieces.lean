import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy
import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean

/-!
# Short pieces of shortest geodesics

A piece of a shortest curve in a chart, run through by arc length, is a geodesic of the chart with
unit speed (`Shortest.unitGeo`). Shortest curves of bounded length are uniformly continuous in a
chart (`exists_stay`).

Archimedean step: T2 exists_stay
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma geoEq_smul {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} {x p a : R3} (h : GeoEq g x p a) (r : ℝ) :
    GeoEq g x (r • p) (r ^ 2 • a) := fun z => by
  have := h z
  simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at this ⊢
  rw [this]; ring

/-- An affine change of time in an integral. -/
lemma lintegral_scale_time {L : ℝ} (hL : 0 < L) (a b : ℝ) (F : ℝ → ℝ≥0∞) :
    ∫⁻ s in Icc a b, ENNReal.ofReal L * F (L * (s - a)) = ∫⁻ σ in Icc 0 (L * (b - a)), F σ := by
  let φ : ℝ ≃ᵐ ℝ := (MeasurableEquiv.mulLeft₀ L hL.ne').trans (MeasurableEquiv.addRight (-(L * a)))
  have hφ : ∀ t, φ t = L * (t - a) := fun t => by
    change L * t + -(L * a) = _; ring
  have h2 : (volume : Measure ℝ).map φ = ENNReal.ofReal |L⁻¹| • volume := by
    have h3 : (φ : ℝ → ℝ) = (fun t => t + -(L * a)) ∘ fun t => L * t := rfl
    rw [h3, ← Measure.map_map (by fun_prop) (by fun_prop), Real.map_volume_mul_left hL.ne',
      Measure.map_smul, (measurePreserving_add_right volume (-(L * a))).map_eq]
  have h4 : (volume : Measure ℝ) = ENNReal.ofReal L • (volume : Measure ℝ).map φ := by
    rw [h2, smul_smul, ← ENNReal.ofReal_mul hL.le, abs_of_pos (inv_pos.2 hL),
      mul_inv_cancel₀ hL.ne', ENNReal.ofReal_one, one_smul]
  conv_rhs => rw [h4]
  rw [Measure.restrict_smul, lintegral_smul_measure, φ.measurableEmbedding.restrict_map,
    lintegral_map_equiv, smul_eq_mul, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have h5 : φ ⁻¹' Icc 0 (L * (b - a)) = Icc a b := by
    ext t
    rw [mem_preimage, hφ, mem_Icc, mem_Icc, mul_le_mul_iff_right₀ hL, sub_le_sub_iff_right,
      mul_nonneg_iff_of_pos_left hL, sub_nonneg]
  rw [h5]
  exact lintegral_congr fun t => by rw [hφ]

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

/-- Shortest curves of bounded length are Lipschitz in a chart. -/
lemma exists_lip (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ B : ℝ, 0 < B ∧ ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 →
        (∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ R) → (∀ s ∈ Icc a b, ∀ t ∈ Icc a b,
          ‖k (c s) - k (c t)‖ ≤ B * |s - t|) ∧
            ∀ᵐ t : ℝ, t ∈ Icc a b → ‖deriv (fun t => k (c t)) t‖ ≤ B := by
  obtain ⟨m, hm, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hx).continuous
    (fun z v hv => chartMetric_pos hG hk z v hv) R
  refine ⟨√(D ^ 2 / m) + 1, by positivity, fun c x y h hD a b h0 hab h1 hs => ?_⟩
  obtain ⟨v, acc, hae, hd⟩ := geodesic_chart hG h hk hx h0 hab h1 fun t ht => (hs t ht).1
  have hv : ∀ t ∈ Icc a b, ‖v t‖ ≤ √(D ^ 2 / m) + 1 := fun t ht => by
    refine (Real.le_sqrt_of_sq_le ?_).trans (lt_add_one _).le
    rw [le_div_iff₀ hm, mul_comm]
    refine (hlow _ _ (hs t ht).2).trans ?_
    rw [(hd t ht).2.2.2]
    exact pow_le_pow_left₀ ENNReal.toReal_nonneg hD 2
  constructor
  · intro s hs' t ht
    exact (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun t ht => (hd t ht).1) hv ht hs'
  · have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    have hb : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [hae, ha, hb] with t h2 h3 h4 ht
    rw [h2 ⟨lt_of_le_of_ne ht.1 h3.symm, lt_of_le_of_ne ht.2 h4⟩]
    exact hv t ht

/-- **Shortest curves of bounded length do not leave a ball of a chart at once.** -/
theorem exists_stay (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ η : ℝ, 0 < η ∧ ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1,
        |s - t| ≤ η → c s ∈ chartCBall k R → c t ∈ chartCBall k (R + 1) := by
  obtain ⟨B, hB, hlip⟩ := exists_lip hG hk hx (R + 1) D
  refine ⟨1 / (6 * B), by positivity, fun c x y h hD s hs t ht hst hcs => ?_⟩
  have hc := continuousOn_of_piecewise h.path.2.2
  let p : ℝ → ℝ := fun θ => s + θ * (t - s)
  have hp : ∀ θ ∈ Icc (0 : ℝ) 1, p θ ∈ Icc (0 : ℝ) 1 := fun θ hθ => by
    simp only [p]; constructor <;> nlinarith [hθ.1, hθ.2, hs.1, hs.2, ht.1, ht.2]
  have hpc : ContinuousOn (fun θ => c (p θ)) (Icc 0 1) :=
    hc.comp (by simp only [p]; fun_prop) hp
  let U : Set M := k.source ∩ k ⁻¹' {z | nrm z < R + 1}
  have hU : IsOpen U := k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
  have hUb : U ⊆ chartCBall k (R + 1) := fun z hz => ⟨hz.1, (show nrm (k z) < R + 1 from hz.2).le⟩
  by_contra hne
  let S : Set ℝ := Icc 0 1 ∩ (fun θ => c (p θ)) ⁻¹' Uᶜ
  have hS : IsCompact S :=
    isCompact_Icc.of_isClosed_subset (hpc.preimage_isClosed_of_isClosed isClosed_Icc
      hU.isClosed_compl) inter_subset_left
  have h1S : (1 : ℝ) ∈ S := ⟨right_mem_Icc.2 zero_le_one, fun h => hne (by
    have := hUb h; simpa [p] using this)⟩
  obtain ⟨θ, hθ, hmin⟩ := hS.exists_isLeast ⟨1, h1S⟩
  have hin : ∀ τ ∈ Ico (0 : ℝ) θ, c (p τ) ∈ U := fun τ hτ => by
    by_contra h2
    exact absurd (hmin ⟨⟨hτ.1, hτ.2.le.trans hθ.1.2⟩, h2⟩) (not_le.2 hτ.2)
  have hsU : c s ∈ U := ⟨hcs.1, lt_of_le_of_lt hcs.2 (lt_add_one R)⟩
  have h0 : 0 < θ := lt_of_le_of_ne hθ.1.1 fun e => hθ.2 (by
    rw [← e]; simpa [p] using hsU)
  have key : ∀ τ ∈ Ico (0 : ℝ) θ, c (p τ) ∈ chartCBall k (R + 1 / 2) := fun τ hτ => by
    refine ⟨(hin τ hτ).1, ?_⟩
    have h3 : ‖k (c (p τ)) - k (c s)‖ ≤ 1 / 6 := by
      rcases eq_or_ne (p τ) s with e | e
      · rw [e]; simp
      have hsub : ∀ r ∈ uIcc s (p τ), c r ∈ k.source ∧ ‖k (c r)‖ ≤ R + 1 := fun r hr => by
        obtain ⟨w, hw, rfl⟩ : ∃ w ∈ Icc (0 : ℝ) τ, p w = r := by
          have h4 : uIcc s (p τ) ⊆ p '' uIcc 0 τ := by
            have := intermediate_value_uIcc (f := p) (a := 0) (b := τ)
              (by simp only [p]; fun_prop)
            simpa [p] using this
          obtain ⟨w, hw, h5⟩ := h4 hr
          rw [uIcc_of_le hτ.1] at hw
          exact ⟨w, hw, h5⟩
        have h6 := hin w ⟨hw.1, hw.2.trans_lt hτ.2⟩
        exact ⟨h6.1, (norm_le_nrm _).trans (show nrm _ < R + 1 from h6.2).le⟩
      have hpτ := hp τ ⟨hτ.1, hτ.2.le.trans hθ.1.2⟩
      have h7 : ‖k (c (p τ)) - k (c s)‖ ≤ B * |p τ - s| := by
        have hlt : min s (p τ) < max s (p τ) := min_lt_max.2 e.symm
        exact (hlip c x y h hD _ _ (le_min hs.1 hpτ.1) hlt (max_le hs.2 hpτ.2) hsub).1 _
          right_mem_uIcc _ left_mem_uIcc
      have h8 : |p τ - s| ≤ 1 / (6 * B) := by
        have : p τ - s = τ * (t - s) := by simp only [p]; ring
        rw [this, abs_mul, abs_of_nonneg hτ.1, abs_sub_comm]
        have := mul_le_mul_of_nonneg_right (hτ.2.le.trans hθ.1.2) (abs_nonneg (s - t))
        linarith
      calc _ ≤ B * |p τ - s| := h7
        _ ≤ B * (1 / (6 * B)) := mul_le_mul_of_nonneg_left h8 hB.le
        _ = 1 / 6 := by field_simp
    have h9 := nrm_add_le (k (c s)) (k (c (p τ)) - k (c s))
    rw [add_sub_cancel] at h9
    have h10 := nrm_le (k (c (p τ)) - k (c s))
    have h11 : nrm (k (c s)) ≤ R := hcs.2
    change nrm _ ≤ _
    linarith
  have hcl : IsClosed (chartCBall k (R + 1 / 2)) := (isCompact_chartCBall hk _).isClosed
  have hlim : Tendsto (fun τ => c (p τ)) (𝓝[<] θ) (𝓝 (c (p θ))) :=
    ((hpc θ hθ.1).mono fun τ hτ => ⟨hτ.1, hτ.2.le.trans hθ.1.2⟩).tendsto.mono_left
      (nhdsWithin_le_of_mem (Ico_mem_nhdsLT h0))
  haveI : (𝓝[<] θ).NeBot := inferInstance
  have h12 : c (p θ) ∈ chartCBall k (R + 1 / 2) := hcl.mem_of_tendsto hlim (by
    filter_upwards [Ico_mem_nhdsLT h0] with τ hτ using key τ hτ)
  exact hθ.2 ⟨h12.1, lt_of_le_of_lt h12.2 (show R + 1 / 2 < R + 1 by linarith)⟩

end

end MathlibExt.KhesinClosed
