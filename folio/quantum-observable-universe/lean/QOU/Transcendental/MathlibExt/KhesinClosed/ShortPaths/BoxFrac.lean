import QOU.Transcendental.MathlibExt.AsymptoticLinking.MeanErgodicFlow

/-!
# The fractional part of the orbit box is small in the mean

Let `f` be integrable on pairs, and let a flow `g` preserve the measure. In the mean over start
points, the integral of `f(g_s x, g_t y)` over a set `R` of times has mass `|R| ‖f‖₁`
(`lintegral_box`). So the box `[0, T₁] × [0, T₂]` and its whole part `[0, ⌊T₁⌋] × [0, ⌊T₂⌋]`
differ by at most `(T₁ + T₂) ‖f‖₁` in the mean (`box_frac`).

Archimedean step: T1 Tonelli and the area of an L-shaped strip
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [MeasurableSpace M] {ν : Measure M} [IsFiniteMeasure ν] {g : ℝ → M → M}

/-- The integrand of the orbit box for a function on pairs. -/
def fbox (f : M × M → ℝ) (g : ℝ → M → M) (p : M × M) (q : ℝ × ℝ) : ℝ := f (g q.1 p.1, g q.2 p.2)

lemma measurable_fbox {f : M × M → ℝ} (hf : Measurable f) (gm : Measurable fun q : ℝ × M => g q.1 q.2) :
    Measurable (Function.uncurry (fbox f g)) :=
  hf.comp ((gm.comp (measurable_snd.fst.prodMk measurable_fst.fst)).prodMk
    (gm.comp (measurable_snd.snd.prodMk measurable_fst.snd)))

/-- **The mean mass of the orbit box over a set of times.** -/
lemma lintegral_box {f : M × M → ℝ} (hf : Measurable f) (gm : Measurable fun q : ℝ × M => g q.1 q.2)
    (pr : ∀ t, MeasurePreserving (g t) ν ν) (R : Set (ℝ × ℝ)) :
    ∫⁻ p, (∫⁻ q in R, ‖fbox f g p q‖ₑ) ∂(ν.prod ν) = volume R * ∫⁻ w, ‖f w‖ₑ ∂(ν.prod ν) := by
  rw [lintegral_lintegral_swap (measurable_fbox hf gm).enorm.aemeasurable]
  have e : ∀ q : ℝ × ℝ, ∫⁻ p, ‖fbox f g p q‖ₑ ∂(ν.prod ν) = ∫⁻ w, ‖f w‖ₑ ∂(ν.prod ν) := fun q =>
    ((pr q.1).prod (pr q.2)).lintegral_comp hf.enorm
  simp only [e, setLIntegral_const, mul_comm]

lemma volume_box_diff {T₁ T₂ : ℝ} (h₁ : 0 ≤ T₁) (h₂ : 0 ≤ T₂) :
    volume (Icc 0 T₁ ×ˢ Icc 0 T₂ \ Icc 0 (⌊T₁⌋₊ : ℝ) ×ˢ Icc 0 (⌊T₂⌋₊ : ℝ)) ≤
      ENNReal.ofReal (T₁ + T₂) := by
  set N₁ : ℝ := (⌊T₁⌋₊ : ℝ)
  set N₂ : ℝ := (⌊T₂⌋₊ : ℝ)
  have s : Icc 0 T₁ ×ˢ Icc 0 T₂ \ Icc 0 N₁ ×ˢ Icc 0 N₂ ⊆
      Icc 0 T₁ ×ˢ Icc N₂ T₂ ∪ Icc N₁ T₁ ×ˢ Icc 0 T₂ := by
    rintro ⟨s, t⟩ ⟨⟨⟨hs0, hs1⟩, ht0, ht1⟩, hn⟩
    simp only [mem_prod, mem_Icc, not_and_or, not_le] at hn
    rcases le_or_gt N₂ t with h | h
    · exact Or.inl ⟨⟨hs0, hs1⟩, h, ht1⟩
    · rcases hn with (hn | hn) | (hn | hn)
      · exact absurd hs0 (not_le.2 hn)
      · exact Or.inr ⟨⟨hn.le, hs1⟩, ht0, ht1⟩
      · exact absurd ht0 (not_le.2 hn)
      · exact absurd h (not_lt.2 hn.le)
  have d₁ : T₁ - N₁ ≤ 1 := by have := Nat.lt_floor_add_one T₁; simp only [N₁]; linarith
  have d₂ : T₂ - N₂ ≤ 1 := by have := Nat.lt_floor_add_one T₂; simp only [N₂]; linarith
  refine (measure_mono s).trans ((measure_union_le _ _).trans ?_)
  rw [Measure.volume_eq_prod, Measure.prod_prod, Measure.prod_prod, Real.volume_Icc,
    Real.volume_Icc, Real.volume_Icc, Real.volume_Icc, sub_zero, sub_zero,
    ENNReal.ofReal_add h₁ h₂]
  gcongr
  · calc ENNReal.ofReal T₁ * ENNReal.ofReal (T₂ - N₂) ≤ ENNReal.ofReal T₁ * ENNReal.ofReal 1 := by
          gcongr
      _ = ENNReal.ofReal T₁ := by simp
  · calc ENNReal.ofReal (T₁ - N₁) * ENNReal.ofReal T₂ ≤ ENNReal.ofReal 1 * ENNReal.ofReal T₂ := by
          gcongr
      _ = ENNReal.ofReal T₂ := by simp

/-- **The box and its whole part differ by at most `(T₁ + T₂) ‖f‖₁` in the mean.** -/
theorem box_frac {f : M × M → ℝ} (hf : Integrable f (ν.prod ν)) (hfm : Measurable f)
    (gm : Measurable fun q : ℝ × M => g q.1 q.2) (pr : ∀ t, MeasurePreserving (g t) ν ν)
    {T₁ T₂ : ℝ} (h₁ : 0 ≤ T₁) (h₂ : 0 ≤ T₂) :
    (∀ᵐ p ∂(ν.prod ν), IntegrableOn (fbox f g p) (Icc 0 T₁ ×ˢ Icc 0 T₂)) ∧
    ∫⁻ p, ‖(∫ q in Icc 0 T₁ ×ˢ Icc 0 T₂, fbox f g p q) -
        ∫ q in Icc 0 (⌊T₁⌋₊ : ℝ) ×ˢ Icc 0 (⌊T₂⌋₊ : ℝ), fbox f g p q‖ₑ ∂(ν.prod ν) ≤
      ENNReal.ofReal (T₁ + T₂) * ∫⁻ w, ‖f w‖ₑ ∂(ν.prod ν) := by
  set A := Icc 0 T₁ ×ˢ Icc 0 T₂
  set B := Icc 0 (⌊T₁⌋₊ : ℝ) ×ˢ Icc 0 (⌊T₂⌋₊ : ℝ)
  have hm : ∀ p, Measurable (fbox f g p) := fun p =>
    (measurable_fbox hfm gm).comp (measurable_const.prodMk measurable_id)
  have hA : volume A ≠ ⊤ := by
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc]
    exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top
  have hfin : ∫⁻ p, (∫⁻ q in A, ‖fbox f g p q‖ₑ) ∂(ν.prod ν) ≠ ⊤ := by
    rw [lintegral_box hfm gm pr]
    exact ENNReal.mul_ne_top hA hf.2.ne
  have hint : ∀ᵐ p ∂(ν.prod ν), IntegrableOn (fbox f g p) A := by
    have hmeas : Measurable fun p => ∫⁻ q in A, ‖fbox f g p q‖ₑ :=
      (measurable_fbox hfm gm).enorm.lintegral_prod_right'
    filter_upwards [ae_lt_top hmeas hfin] with p hp
    exact ⟨(hm p).aestronglyMeasurable, hp⟩
  refine ⟨hint, ?_⟩
  have hBA : B ⊆ A := prod_mono (Icc_subset_Icc_right (Nat.floor_le h₁))
    (Icc_subset_Icc_right (Nat.floor_le h₂))
  have hB : MeasurableSet B := measurableSet_Icc.prod measurableSet_Icc
  calc _ ≤ ∫⁻ p, (∫⁻ q in A \ B, ‖fbox f g p q‖ₑ) ∂(ν.prod ν) := by
        refine lintegral_mono_ae ?_
        filter_upwards [hint] with p hp
        rw [← setIntegral_sdiff hB hp hBA]
        exact enorm_integral_le_lintegral_enorm _
    _ = volume (A \ B) * ∫⁻ w, ‖f w‖ₑ ∂(ν.prod ν) := lintegral_box hfm gm pr _
    _ ≤ _ := by gcongr; exact volume_box_diff h₁ h₂

end

end MathlibExt.KhesinClosed
