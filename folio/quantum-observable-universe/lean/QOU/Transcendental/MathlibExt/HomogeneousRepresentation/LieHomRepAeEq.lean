import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ContDiffOnMeanFun

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 14 of 19: `lieHom_rep_ae_eq`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.lieHom_rep_ae_eq`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
variable [MeasurableSpace Aˣ] [MeasurableSpace Y] [MulAction Aˣ Y] [MeasurableSMul Aˣ Y]
variable {ν : Measure Y} [SMulInvariantMeasure Aˣ Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- **The Lie algebra acts by differentiation.** If a smooth vector is represented by the function
`a y₀ ↦ U a`, and `U` is differentiable on the units, then `ρ(x)` of the vector is represented by
`a y₀ ↦ -DU(a)(x a)`. -/
theorem lieHom_rep_ae_eq {y₀ : Y} {U : A → E}
    (hU : ∀ a : Aˣ, DifferentiableAt ℝ U a) (F : smoothVectors (rep Aˣ E ν p))
    (hF : ∀ᵐ y ∂ν, ∀ a : Aˣ, a • y₀ = y → (F : Lp E p ν) y = U a) (x : A) :
    ∀ᵐ y ∂ν, ∀ a : Aˣ, a • y₀ = y →
      (lieHom (rep Aˣ E ν p) x F : Lp E p ν) y = -fderiv ℝ U a (x * a) := by
  let π := rep Aˣ E ν p
  have hπ (g : Aˣ) (F : Lp E p ν) : π g F =ᵐ[ν] fun y => F (g⁻¹ • y) :=
    DomMulAct.smul_Lp_ae_eq _ _
  let t : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1)
  have ht0 (n : ℕ) : t n ≠ 0 := Nat.one_div_pos_of_nat.ne'
  have ht : Filter.Tendsto t Filter.atTop (𝓝[≠] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨tendsto_one_div_add_atTop_nhds_zero_nat,
      Filter.Eventually.of_forall ht0⟩
  have hk (z : A) : HasDerivAt (fun s : ℝ => 1 + s • z) z 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const z).const_add 1
  -- the difference quotients converge in `Lᵖ`
  let D : ℕ → Lp E p ν := fun n => (t n)⁻¹ • (orbit π F.1 (1 + t n • x) - F.1)
  have hD : Filter.Tendsto D Filter.atTop (𝓝 (lieHom π x F : Lp E p ν)) := by
    have h₁ := hasFDerivAt_orbit F.2 1
    rw [Units.val_one] at h₁
    have h₂ : HasDerivAt (fun s : ℝ => orbit π F.1 (1 + s • x)) (lieHom π x F : Lp E p ν) 0 := by
      have h : HasFDerivAt (orbit π F.1) (fderiv ℝ (orbit π F.1) 1) (1 + (0 : ℝ) • x) := by
        rw [zero_smul, add_zero]
        exact h₁
      exact h.comp_hasDerivAt (f := fun s : ℝ => 1 + s • x) 0 (hk x)
    have h₃ : orbit π F.1 1 = F.1 := by
      refine (orbit_coe π F.1 1).trans ?_
      rw [map_one]
      rfl
    have h₄ := h₂.tendsto_slope_zero.comp ht
    refine h₄.congr fun n => ?_
    simp only [comp_apply, zero_add, zero_smul, add_zero, h₃, D]
  obtain ⟨ns, hns, hae⟩ := (tendstoInMeasure_of_tendsto_Lp hD).exists_seq_tendsto_ae
  -- the difference quotients, pointwise
  have hP : ∀ᵐ y ∂ν, ∀ n, IsUnit (1 + t n • x) → ∀ a : Aˣ, a • y₀ = y →
      D n y = (t n)⁻¹ • (U (Ring.inverse (1 + t n • x) * a) - U a) := by
    refine ae_all_iff.mpr fun n => ?_
    by_cases hn : IsUnit (1 + t n • x)
    · obtain ⟨g, hg⟩ := hn
      have h₁ := (measurePreserving_smul g⁻¹ ν).quasiMeasurePreserving.ae hF
      have h₂ : D n =ᵐ[ν] fun y => (t n)⁻¹ • ((π g F.1 : Lp E p ν) y - F.1 y) := by
        have : D n = (t n)⁻¹ • (π g F.1 - F.1) := by
          simp only [D]
          rw [← hg, orbit_coe]
        rw [this]
        filter_upwards [Lp.coeFn_smul (t n)⁻¹ (π g F.1 - F.1), Lp.coeFn_sub (π g F.1) F.1]
          with y hy hy'
        rw [hy, Pi.smul_apply, hy', Pi.sub_apply]
      filter_upwards [hF, h₁, h₂, hπ g F.1] with y h₃ h₄ h₅ h₆ _ a ha
      rw [h₅, h₆, h₃ a ha, h₄ (g⁻¹ * a) (by rw [mul_smul, ha]), ← hg, Ring.inverse_unit,
        Units.val_mul]
    · exact Filter.Eventually.of_forall fun y h => absurd h hn
  filter_upwards [hae, hP] with y h₁ h₂ a ha
  have h₃ : HasDerivAt (fun s : ℝ => U (Ring.inverse (1 + s • x) * a)) (-fderiv ℝ U a (x * a)) 0 := by
    have h₄ : HasDerivAt (fun s : ℝ => Ring.inverse (1 + s • x) * (a : A)) (-(x * a)) 0 := by
      have h₅ : HasDerivAt (fun s : ℝ => Ring.inverse (1 + s • x)) (-x) 0 := by
        have h₆ := hasFDerivAt_ringInverse (𝕜 := ℝ) (1 : Aˣ)
        have h₇ : HasFDerivAt Ring.inverse
            (-ContinuousLinearMap.mulLeftRight ℝ A ((1 : Aˣ)⁻¹ : Aˣ) ((1 : Aˣ)⁻¹ : Aˣ))
            (1 + (0 : ℝ) • x) := by
          rw [zero_smul, add_zero]
          exact h₆
        have h₈ := h₇.comp_hasDerivAt (f := fun s : ℝ => 1 + s • x) 0 (hk x)
        simpa [Function.comp_def] using h₈
      simpa using h₅.mul_const (a : A)
    have h₅ : HasFDerivAt U (fderiv ℝ U a) (Ring.inverse (1 + (0 : ℝ) • x) * (a : A)) := by
      rw [zero_smul, add_zero, Ring.inverse_one, one_mul]
      exact (hU a).hasFDerivAt
    have h₆ := h₅.comp_hasDerivAt (f := fun s : ℝ => Ring.inverse (1 + s • x) * (a : A)) 0 h₄
    rwa [map_neg] at h₆
  have h₄ := (h₃.tendsto_slope_zero.comp ht).comp hns.tendsto_atTop
  refine tendsto_nhds_unique h₁ (h₄.congr' ?_)
  have h₅ : ∀ᶠ n in Filter.atTop, IsUnit (1 + t n • x) := by
    have h₆ : Filter.Tendsto (fun n => 1 + t n • x) Filter.atTop (𝓝 (1 : A)) := by
      have := ((hk x).continuousAt.tendsto.comp (ht.mono_right nhdsWithin_le_nhds))
      simpa [Function.comp_def] using this
    exact h₆.eventually ((isOpen_isUnit A).mem_nhds isUnit_one)
  filter_upwards [hns.tendsto_atTop.eventually h₅] with n hn
  rw [h₂ _ hn a ha]
  simp only [comp_apply, zero_add, zero_smul, add_zero, Ring.inverse_one, one_mul]

end MathlibExt.HomogeneousRepresentation
