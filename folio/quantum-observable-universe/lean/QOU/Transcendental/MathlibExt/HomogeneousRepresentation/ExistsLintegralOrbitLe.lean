import Mathlib.MeasureTheory.Group.LIntegral
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ContinuousOrthogonalRep

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 4 of 19: `exists_lintegral_orbit_le`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.exists_lintegral_orbit_le`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal Topology Pointwise

variable {G Y : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction G Y] [ContinuousSMul G Y] {ν : Measure Y} [SMulInvariantMeasure G Y ν]
variable {l : Measure G} [l.IsMulLeftInvariant]

/-- **Integrals over a compact set of the group are bounded by integrals over the space.** -/
theorem exists_lintegral_orbit_le [IsFiniteMeasure ν] [IsFiniteMeasureOnCompacts l] [SFinite l]
    [LocallyCompactSpace G] [T2Space G]
    {y₀ : Y} (hy : ∀ U ∈ 𝓝 (1 : G), ν ((· • y₀) '' U) ≠ 0) {K : Set G} (hK : IsCompact K) :
    ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∀ F : Y → ℝ≥0∞, Measurable F →
      ∫⁻ h in K, F (h⁻¹ • y₀) ∂l ≤ C * ∫⁻ y, F y ∂ν := by
  obtain ⟨B, hB, hB1⟩ := exists_compact_mem_nhds (1 : G)
  have hV := hy B hB1
  have hV' : ν ((· • y₀) '' B) ≠ ∞ := measure_ne_top _ _
  have hBK : l (B * K) ≠ ∞ := (hB.mul hK).measure_lt_top.ne
  refine ⟨(ν ((· • y₀) '' B))⁻¹ * l (B * K), ENNReal.mul_ne_top (ENNReal.inv_ne_top.mpr hV) hBK,
    fun F hF => ?_⟩
  have hm : Measurable fun z : Y × G => F (z.2⁻¹ • z.1) :=
    hF.comp (continuous_snd.inv.smul continuous_fst).measurable
  -- the mean over `B K` is large at the points of `B y₀`
  have h₁ : ∀ x ∈ B, ∫⁻ h in K, F (h⁻¹ • y₀) ∂l ≤ ∫⁻ h in B * K, F (h⁻¹ • x • y₀) ∂l := by
    intro x hx
    rw [← lintegral_indicator hK.measurableSet, ← lintegral_indicator (hB.mul hK).measurableSet,
      ← lintegral_mul_left_eq_self (μ := l) ((B * K).indicator _) x]
    refine lintegral_mono fun h => ?_
    by_cases hh : h ∈ K
    · rw [indicator_of_mem hh, indicator_of_mem (mul_mem_mul hx hh), mul_inv_rev, smul_smul,
        inv_mul_cancel_right]
    · rw [indicator_of_notMem hh]
      exact zero_le _
  have h₂ : ∫⁻ y, ∫⁻ h in B * K, F (h⁻¹ • y) ∂l ∂ν = l (B * K) * ∫⁻ y, F y ∂ν := by
    rw [lintegral_lintegral_swap hm.aemeasurable]
    have (h : G) : ∫⁻ y, F (h⁻¹ • y) ∂ν = ∫⁻ y, F y ∂ν :=
      (measurePreserving_smul h⁻¹ ν).lintegral_comp hF
    simp only [this]
    rw [setLIntegral_const, mul_comm]
  have h₃ := mul_meas_ge_le_lintegral (μ := ν) (f := fun y => ∫⁻ h in B * K, F (h⁻¹ • y) ∂l)
    hm.lintegral_prod_right' (∫⁻ h in K, F (h⁻¹ • y₀) ∂l)
  rw [h₂] at h₃
  have h₄ : ν ((· • y₀) '' B) * ∫⁻ h in K, F (h⁻¹ • y₀) ∂l ≤ l (B * K) * ∫⁻ y, F y ∂ν := by
    rw [mul_comm]
    refine (mul_le_mul_right (measure_mono ?_) _).trans h₃
    rintro _ ⟨x, hx, rfl⟩
    exact h₁ x hx
  rw [mul_assoc, ← ENNReal.mul_le_iff_le_inv hV hV']
  exact h₄

end MathlibExt.HomogeneousRepresentation
