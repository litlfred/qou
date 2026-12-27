import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.LintegralRangeLe

/-!
# The mean error for orbits that are closed by shortest geodesics: `mean_errR`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- The bound for the error, as a sum over the unit loops and the end loops. -/
def errR {Z : Type*} (γ : ℕ → Z → Z) (F₀ : ℕ → ℕ → Z × Z → ℝ≥0∞) (F₁ F₂ : ℕ → Z × Z → ℝ≥0∞)
    (F₃ : Z × Z → ℝ≥0∞) (N₁ N₂ : ℕ) (v : Z × Z) : ℝ≥0∞ :=
  ∑ i ∈ Finset.range (N₁ + 1), F₀ i N₂ (γ i v.1, γ N₂ v.2) +
    ∑ j ∈ Finset.range N₂, F₀ N₁ j (γ N₁ v.1, γ j v.2) +
      ∑ i ∈ Finset.range (N₁ + 1), F₁ i (γ i v.1, v.2) +
        ∑ j ∈ Finset.range (N₂ + 1), F₂ j (v.1, γ j v.2) + F₃ v

/-- **The mean of the bound for the error.** -/
theorem mean_errR {Z : Type*} [MeasurableSpace Z] {P : Measure Z} [SFinite P] {γ : ℕ → Z → Z}
    (hγ : ∀ i, MeasurePreserving (γ i) P P) {F₀ : ℕ → ℕ → Z × Z → ℝ≥0∞}
    {F₁ F₂ : ℕ → Z × Z → ℝ≥0∞} {F₃ : Z × Z → ℝ≥0∞} {C₀ C₁ C₂ C₃ : ℝ≥0∞}
    (m₀ : ∀ i j, Measurable (F₀ i j)) (m₁ : ∀ i, Measurable (F₁ i)) (m₂ : ∀ i, Measurable (F₂ i))
    (m₃ : Measurable F₃) (i₀ : ∀ i j, ∫⁻ v, F₀ i j v ∂(P.prod P) ≤ C₀)
    (i₁ : ∀ i, ∫⁻ v, F₁ i v ∂(P.prod P) ≤ C₁) (i₂ : ∀ i, ∫⁻ v, F₂ i v ∂(P.prod P) ≤ C₂)
    (i₃ : ∫⁻ v, F₃ v ∂(P.prod P) ≤ C₃) {T₁ T₂ : ℝ} {N₁ N₂ : ℕ} (a₁ : (N₁ : ℝ) ≤ T₁)
    (a₂ : (N₂ : ℝ) ≤ T₂) : Measurable (errR γ F₀ F₁ F₂ F₃ N₁ N₂) ∧
      ∫⁻ v, errR γ F₀ F₁ F₂ F₃ N₁ N₂ v ∂(P.prod P) ≤
        (C₀ + C₁ + C₂ + C₃) * ENNReal.ofReal (1 + T₁ + T₂) := by
  have qa : ∀ i j, MeasurePreserving (fun v : Z × Z => (γ i v.1, γ j v.2))
      (P.prod P) (P.prod P) := fun i j => (hγ i).prod (hγ j)
  have qb : ∀ i, MeasurePreserving (fun v : Z × Z => (γ i v.1, v.2))
      (P.prod P) (P.prod P) := fun i => (hγ i).prod (MeasurePreserving.id P)
  have qd : ∀ j, MeasurePreserving (fun v : Z × Z => (v.1, γ j v.2))
      (P.prod P) (P.prod P) := fun j => (MeasurePreserving.id P).prod (hγ j)
  obtain ⟨u1, v1⟩ := lintegral_range_le (P := P.prod P) (N₁ + 1)
    (fun i v => F₀ i N₂ (γ i v.1, γ N₂ v.2)) C₀ (fun i => (m₀ _ _).comp (qa i N₂).measurable)
      fun i => ((qa i N₂).lintegral_comp (m₀ _ _)).trans_le (i₀ _ _)
  obtain ⟨u2, v2⟩ := lintegral_range_le (P := P.prod P) N₂
    (fun j v => F₀ N₁ j (γ N₁ v.1, γ j v.2)) C₀ (fun j => (m₀ _ _).comp (qa N₁ j).measurable)
      fun j => ((qa N₁ j).lintegral_comp (m₀ _ _)).trans_le (i₀ _ _)
  obtain ⟨u3, v3⟩ := lintegral_range_le (P := P.prod P) (N₁ + 1)
    (fun i v => F₁ i (γ i v.1, v.2)) C₁ (fun i => (m₁ _).comp (qb i).measurable)
      fun i => ((qb i).lintegral_comp (m₁ _)).trans_le (i₁ _)
  obtain ⟨u4, v4⟩ := lintegral_range_le (P := P.prod P) (N₂ + 1)
    (fun j v => F₂ j (v.1, γ j v.2)) C₂ (fun j => (m₂ _).comp (qd j).measurable)
      fun j => ((qd j).lintegral_comp (m₂ _)).trans_le (i₂ _)
  refine ⟨(((u1.add u2).add u3).add u4).add m₃, ?_⟩
  have tot : ∫⁻ v, errR γ F₀ F₁ F₂ F₃ N₁ N₂ v ∂(P.prod P) ≤ (N₁ + 1 : ℕ) * C₀ + N₂ * C₀ +
      (N₁ + 1 : ℕ) * C₁ + (N₂ + 1 : ℕ) * C₂ + C₃ := by
    unfold errR
    rw [lintegral_add_right _ m₃, lintegral_add_right _ u4, lintegral_add_right _ u3,
      lintegral_add_right _ u2]
    exact add_le_add (add_le_add (add_le_add (add_le_add v1 v2) v3) v4) i₃
  refine tot.trans ?_
  set S := ENNReal.ofReal (1 + T₁ + T₂)
  have cast : ∀ n : ℕ, (n : ℝ) ≤ 1 + T₁ + T₂ → (n : ℝ≥0∞) ≤ S := fun n hn => by
    rw [← ENNReal.ofReal_natCast]; exact ENNReal.ofReal_le_ofReal hn
  have p₁ : (0 : ℝ) ≤ N₁ := Nat.cast_nonneg _
  have p₂ : (0 : ℝ) ≤ N₂ := Nat.cast_nonneg _
  have s0 : ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s1 : ((N₁ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s2 : ((N₂ + 1 : ℕ) : ℝ≥0∞) ≤ S := cast _ (by push_cast; linarith)
  have s3 : (1 : ℝ≥0∞) ≤ S := by simpa using cast 1 (by push_cast; linarith)
  calc _ = ((N₁ + 1 + N₂ : ℕ) : ℝ≥0∞) * C₀ + (N₁ + 1 : ℕ) * C₁ + (N₂ + 1 : ℕ) * C₂ +
        1 * C₃ := by push_cast; ring
    _ ≤ S * C₀ + S * C₁ + S * C₂ + S * C₃ := by gcongr
    _ = _ := by ring

end

end MathlibExt.KhesinClosed
