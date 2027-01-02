import QOU.Transcendental.MathlibExt.HaarUnitsBound
import QOU.Transcendental.MathlibExt.NumberFieldComparison
import QOU.Transcendental.MathlibExt.ProductDomination
import QOU.Transcendental.MathlibExt.SiegelRadii

/-!
# The integral of the weight over a Siegel set, step 1 of 6: `lintegral_frames_lt_top`

The overview is in `QOU.Transcendental.MathlibExt.SiegelIntegral`.

Archimedean step: T3 `GeneralLinear.lintegral_frames_lt_top`
-/

namespace MathlibExt.GeneralLinear

open Set MeasureTheory Measure HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates
  FrameIntegral TorusIntegral Module EquivariantDecomposition
open scoped ENNReal

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ}

variable (𝕜) in
/-- The integral over the frames at all places. -/
theorem lintegral_frames_lt_top [Nonempty ι] {m : ℕ} (hm : m < n * ∑ i, finrank ℝ (𝕜 i)) {c : ℝ}
    (hc : 0 ≤ c) {ρ : ℝ} (hρ : 1 ≤ ρ) (i₀ : ι) (C : ℝ) :
    ∫⁻ v in Set.pi univ fun i => boundedFrames (𝕜 i) (n + 1) (n + 1) c,
      (region (fun i => finrank ℝ (𝕜 i)) n ρ).indicator
        (fun r => ENNReal.ofReal (C * (r i₀ (Fin.last n) * (r i₀ 0)⁻¹) ^ m))
        (fun i j => radius (v i) j)
      ∂(Measure.pi fun i => Measure.pi fun _ : Fin (n + 1) =>
        (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1))))) < ⊤ := by
  let e i := finrank ℝ (𝕜 i)
  have he (i : ι) : 1 ≤ e i := finrank_pos
  choose C₁ hC₁ h₁ using fun i => exists_lintegral_frame_le (𝕜 i)
    (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1)))) hc le_rfl
  let I : Set (Fin (n + 1) → ℝ) := Set.pi univ fun _ => Ioi 0
  have hI : MeasurableSet I := MeasurableSet.univ_pi fun _ => measurableSet_Ioi
  let f (i : ι) (r : Fin (n + 1) → ℝ) : ℝ≥0∞ :=
    C₁ i * I.indicator (density (e i) (n + 1) (n + 1)) r
  have hf (i : ι) : Measurable (f i) := ((measurable_density _ _ _).indicator hI).const_mul _
  have hf' (i : ι) (r) : f i r ≠ ⊤ := by
    refine ENNReal.mul_ne_top (hC₁ i) ?_
    by_cases hr : r ∈ I
    · rw [indicator_of_mem hr]
      exact ENNReal.prod_ne_top fun j _ => ENNReal.ofReal_ne_top
    · rw [indicator_of_notMem hr]
      exact ENNReal.zero_ne_top
  have hmeas : MeasurableSet (region e n ρ) := measurableSet_region
  have hr (i : ι) (j : Fin (n + 1)) : Measurable fun r : ι → Fin (n + 1) → ℝ => r i j :=
    (measurable_pi_apply j).comp (measurable_pi_apply i)
  let F : (ι → Fin (n + 1) → ℝ) → ℝ≥0∞ := (region e n ρ).indicator
    fun r => ENNReal.ofReal (C * (r i₀ (Fin.last n) * (r i₀ 0)⁻¹) ^ m)
  have hF : Measurable F := Measurable.indicator
    ((((hr _ _).mul (hr _ _).inv).pow_const _).const_mul _).ennreal_ofReal hmeas
  have hσ (i : ι) : SigmaFinite (Measure.pi fun _ : Fin (n + 1) =>
      (volume : Measure (EuclideanSpace (𝕜 i) (Fin (n + 1))))) := Measure.pi.sigmaFinite _
  rw [restrict_pi_pi]
  refine (ProductDomination.lintegral_le
    (l := (volume : Measure (Fin (n + 1) → ℝ))) (F := F)
    (T := fun i (v : Fin (n + 1) → EuclideanSpace (𝕜 i) (Fin (n + 1))) (j : Fin (n + 1)) =>
      radius v j)
    (fun i => measurable_pi_iff.2 fun j => measurable_radius j) hf hf' (fun i F hF => ?_)
    hF).trans_lt ?_
  · refine (h₁ i F hF).trans_eq ?_
    refine (lintegral_const_mul (C₁ i) ((measurable_density _ _ _).mul hF)).symm.trans ?_
    rw [← lintegral_indicator hI]
    refine lintegral_congr fun r => ?_
    by_cases hr : r ∈ I
    · simp only [f, indicator_of_mem hr, mul_assoc]
      rfl
    · simp only [f, indicator_of_notMem hr, mul_zero, zero_mul]
  · have h₂ := ((integrableOn_region he hm hρ i₀).const_mul C).lintegral_lt_top
    rw [← lintegral_indicator hmeas] at h₂
    refine lt_of_le_of_lt (lintegral_mono fun r => ?_) (lt_of_eq_of_lt
      (lintegral_const_mul (∏ i, C₁ i) ?_) (ENNReal.mul_lt_top
        (ENNReal.prod_lt_top fun i _ => (hC₁ i).lt_top) h₂))
    · by_cases hr' : r ∈ region e n ρ
      · have h₃ (i : ι) : r i ∈ I := fun j _ => hr'.1 i j
        simp only [F, f, indicator_of_mem hr', indicator_of_mem (h₃ _)]
        rw [Finset.prod_mul_distrib, mul_assoc]
        refine mul_le_mul_right (le_of_eq ?_) _
        have h₄ : ∏ i, density (e i) (n + 1) (n + 1) (r i) = ENNReal.ofReal
            (∏ i, ∏ j : Fin (n + 1), r i j ^ (e i * (2 * (n - j) + 1) - 1)) := by
          rw [ENNReal.ofReal_prod_of_nonneg fun i _ =>
            Finset.prod_nonneg fun j _ => pow_nonneg (hr'.1 i j).le _]
          refine Finset.prod_congr rfl fun i _ => ?_
          rw [ENNReal.ofReal_prod_of_nonneg fun j _ => pow_nonneg (hr'.1 i j).le _, density]
          refine Finset.prod_congr rfl fun j _ => ?_
          have h₅ : e i * (n + 1 - j) - 1 + e i * (n + 1 - 1 - j) = e i * (2 * (n - j) + 1) -
              1 := by
            have h₆ : n + 1 - (j : ℕ) = n - j + 1 := by omega
            have h₇ := he i
            rw [h₆, Nat.add_sub_cancel, mul_add, mul_add, mul_one, two_mul, mul_add]
            omega
          rw [h₅]
        rw [h₄, ← ENNReal.ofReal_mul
          (Finset.prod_nonneg fun i _ => Finset.prod_nonneg fun j _ => pow_nonneg (hr'.1 i j).le _)]
        refine congrArg _ ?_
        ring
      · simp only [F, indicator_of_notMem hr', mul_zero]
        exact zero_le
    · refine Measurable.indicator (Measurable.ennreal_ofReal (Measurable.const_mul
        ((((hr _ _).mul (hr _ _).inv).pow_const _).mul ?_) _)) hmeas
      exact Finset.measurable_prod _ fun i _ => Finset.measurable_prod _ fun j _ =>
        (hr i j).pow_const _

end MathlibExt.GeneralLinear
