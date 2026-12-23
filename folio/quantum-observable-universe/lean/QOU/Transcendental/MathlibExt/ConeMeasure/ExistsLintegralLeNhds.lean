import QOU.Transcendental.MathlibExt.ConeMeasure.MeasureMulLeOfSwap

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 10 of 11: `exists_lintegral_le_nhds`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.exists_lintegral_le_nhds`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

variable [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ}
  [l.IsMulRightInvariant] [l.IsOpenPosMeasure] [IsFiniteMeasureOnCompacts l] {ν : Measure (Herm A)}
  [ν.IsAddHaarMeasure] {G₀ : Subgroup Aˣ}

/-- **The bound near a point.** -/
theorem exists_lintegral_le_nhds (hG : IsOpen (G₀ : Set Aˣ)) {g₀ : Aˣ} (hg₀ : g₀ ∈ G₀) :
    ∃ Y ∈ 𝓝 (square g₀), ∃ C' : Set Aˣ, IsCompact C' ∧ C' ⊆ G₀ ∧ ∃ M : ℝ≥0,
      ∀ ψ : Herm A → ℝ≥0∞, Measurable ψ →
        ∫⁻ x in Y, ψ x ∂ν ≤ M * ∫⁻ g in C', ψ (square g) ∂l := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : LocallyCompactSpace Aˣ := (Units.isOpenEmbedding_val (R := A)).locallyCompactSpace
  have : SecondCountableTopology Aˣ :=
    (Units.isOpenEmbedding_val (R := A)).isEmbedding.secondCountableTopology
  obtain ⟨N, hN₁, hNG, hN⟩ := local_compact_nhds (hG.mem_nhds G₀.one_mem)
  let B : Set (Herm A) := interior (square '' N)
  have hB₁ : (1 : Herm A) ∈ B := mem_interior_iff_mem_nhds.2 (image_mem_nhds hN₁)
  have hBν : ν B ≠ ⊤ := ((measure_mono interior_subset).trans_lt
    (hN.image continuous_square).measure_lt_top).ne
  have h₁ : ∀ᶠ p : Aˣ × Herm A in 𝓝 (1, square g₀),
      sandwich (↑(g₀ * p.1)⁻¹ : A) (star (↑(g₀ * p.1)⁻¹ : A)) p.2 ∈ B :=
    eventually_sandwich_mem g₀ isOpen_interior hB₁
  rw [nhds_prod_eq] at h₁
  obtain ⟨N₁, hN₁', Y₁, hY₁, h₁⟩ := eventually_prod_iff.1 h₁
  obtain ⟨N', hN'₁, hN'G, hN'⟩ := local_compact_nhds (inter_mem hN₁' (hG.mem_nhds G₀.one_mem))
  obtain ⟨Y, hYY, hY, hY₀⟩ := mem_nhds_iff.1 hY₁
  let W : Set Aˣ := (g₀ * ·) '' N'
  have hW : IsCompact W := hN'.image (continuous_const.mul continuous_id)
  have hWl : l W ≠ 0 := by
    have h₂ : W ∈ 𝓝 g₀ := by
      have h := (Homeomorph.mulLeft g₀).isOpenMap.image_mem_nhds hN'₁
      have h' : (Homeomorph.mulLeft g₀) 1 = g₀ := mul_one g₀
      rwa [h'] at h
    exact (Measure.measure_pos_of_mem_nhds l h₂).ne'
  obtain ⟨R, hR⟩ := hW.exists_bound_of_continuousOn continuous_det_sandwich.continuousOn
  refine ⟨Y, hY.mem_nhds hY₀, W * N, hW.mul hN, ?_,
    R.toNNReal * (ν B).toNNReal / (l W).toNNReal, fun ψ hψ => ?_⟩
  · rintro _ ⟨_, ⟨n, hn, rfl⟩, m, hm, rfl⟩
    exact G₀.mul_mem (G₀.mul_mem hg₀ (hN'G hn).2) (hNG hm)
  have h₂ (g : Aˣ) (hg : g ∈ W) :
      ∫⁻ x in Y, ψ x ∂ν ≤ R.toNNReal * ∫⁻ x in B, ψ (sandwich (g : A) (star (g : A)) x) ∂ν := by
    have h₄ : ∀ x ∈ Y, sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) x ∈ B := by
      obtain ⟨n, hn, rfl⟩ := hg
      exact fun x hx => h₁ (hN'G hn).1 (hYY hx)
    refine (setLIntegral_le_det hY.measurableSet hψ h₄).trans ?_
    refine mul_le_mul_right' (ENNReal.ofReal_le_ofReal ?_) _
    have h₅ := hR g hg
    rw [Real.norm_eq_abs, abs_abs] at h₅
    exact h₅
  have h₃ (x : Herm A) (hx : x ∈ B) : ∫⁻ g in W, ψ (sandwich (g : A) (star (g : A)) x) ∂l ≤
      ∫⁻ g in W * N, ψ (square g) ∂l := by
    obtain ⟨a, ha, rfl⟩ := interior_subset hx
    exact setLIntegral_square_mul_le hW hN ha ψ
  have hWt : l W ≠ ⊤ := hW.measure_lt_top.ne
  have h₄ : l W * ∫⁻ x in Y, ψ x ∂ν ≤ R.toNNReal * (ν B * ∫⁻ g in W * N, ψ (square g) ∂l) :=
    measure_mul_le_of_swap hW.measurableSet isOpen_interior.measurableSet
      (f := fun p : Aˣ × Herm A => ψ (sandwich (p.1 : A) (star (p.1 : A)) p.2))
      (hψ.comp continuous_sandwich.measurable) h₂ h₃
  rw [ENNReal.coe_div (ENNReal.toNNReal_ne_zero.2 ⟨hWl, hWt⟩), ENNReal.coe_mul,
    ENNReal.coe_toNNReal hBν, ENNReal.coe_toNNReal hWt, ENNReal.div_eq_inv_mul, mul_assoc, mul_assoc]
  rw [← ENNReal.div_eq_inv_mul]
  exact (ENNReal.le_div_iff_mul_le (Or.inl hWl) (Or.inl hWt)).2 ((mul_comm _ _).trans_le h₄)

end MathlibExt.HermitianSquares
