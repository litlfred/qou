import Mathlib.MeasureTheory.Function.LpSeminorm.CompareExp
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.IntegrableOnOrbit

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 6 of 19: `exists_integral_orbit_le`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.exists_integral_orbit_le`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal Topology Pointwise

variable {G Y E : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction G Y] [ContinuousSMul G Y] {ν : Measure Y} [SMulInvariantMeasure G Y ν]
variable {l : Measure G} [l.IsMulLeftInvariant] [NormedAddCommGroup E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- **Pulling back to the group is bounded from `Lᵖ(Y)` to `L¹` of a compact set.** The measure on the
group is invariant on the left only, and the function is `a ↦ F(a y₀)`, without the inverse of
`exists_lintegral_orbit_le`. -/
theorem exists_integral_orbit_le [IsFiniteMeasure ν] [IsFiniteMeasureOnCompacts l] [SFinite l]
    [LocallyCompactSpace G] [T2Space G] {y₀ : Y} (hy : ∀ U ∈ 𝓝 (1 : G), ν ((· • y₀) '' U) ≠ 0)
    {K : Set G} (hK : IsCompact K) :
    ∃ C : ℝ, ∀ F : Lp E p ν, IntegrableOn (fun a => F (a • y₀)) K l ∧
      ∫ a in K, ‖F (a • y₀)‖ ∂l ≤ C * ‖F‖ := by
  -- the bound by the integral of `|F|`
  have h₁ : ∃ C : ℝ≥0∞, C ≠ ∞ ∧ ∀ F : Y → ℝ≥0∞, Measurable F →
      ∫⁻ a in K, F (a • y₀) ∂l ≤ C * ∫⁻ y, F y ∂ν := by
    by_cases hK0 : l K = 0
    · exact ⟨0, ENNReal.zero_ne_top, fun F _ => by rw [setLIntegral_measure_zero _ _ hK0]; exact zero_le⟩
    have := isOpenPosMeasure_of_mulLeftInvariant_of_compact K hK hK0
    obtain ⟨B, hB, hB1⟩ := exists_compact_mem_nhds (1 : G)
    have hB0 : l B ≠ 0 := (Measure.measure_pos_of_mem_nhds l hB1).ne'
    have hBt : l B ≠ ∞ := hB.measure_lt_top.ne
    have hBK := hB.mul hK
    have hBK' := hBK.inv.mul hB
    obtain ⟨C, hC, h⟩ := exists_lintegral_orbit_le (l := l) hy hBK'
    refine ⟨(l B)⁻¹ * (l (B * K) * C), ENNReal.mul_ne_top (ENNReal.inv_ne_top.mpr hB0)
      (ENNReal.mul_ne_top hBK.measure_lt_top.ne hC), fun F hF => ?_⟩
    have hm : Measurable fun z : G × G => F (z.1⁻¹ • z.2 • y₀) := hF.comp
      (continuous_fst.inv.smul (continuous_snd.smul continuous_const)).measurable
    have h₂ : ∀ b ∈ B, ∫⁻ a in K, F (a • y₀) ∂l ≤ ∫⁻ a in B * K, F (b⁻¹ • a • y₀) ∂l := by
      intro b hb
      rw [← lintegral_indicator hK.measurableSet, ← lintegral_indicator hBK.measurableSet,
        ← lintegral_mul_left_eq_self (μ := l) ((B * K).indicator _) b]
      refine lintegral_mono fun a => ?_
      by_cases ha : a ∈ K
      · rw [indicator_of_mem ha, indicator_of_mem (mul_mem_mul hb ha), mul_smul, inv_smul_smul]
      · rw [indicator_of_notMem ha]
        exact zero_le
    have h₃ : ∀ a ∈ B * K, ∫⁻ b in B, F (b⁻¹ • a • y₀) ∂l ≤ C * ∫⁻ y, F y ∂ν := by
      intro a ha
      refine le_trans ?_ (h F hF)
      rw [← lintegral_indicator hB.measurableSet, ← lintegral_indicator hBK'.measurableSet,
        ← lintegral_mul_left_eq_self (μ := l) (B.indicator _) a]
      refine lintegral_mono fun b => ?_
      by_cases hb : a * b ∈ B
      · have hb' : b ∈ (B * K)⁻¹ * B := by
          simpa using mul_mem_mul (Set.inv_mem_inv.mpr ha) hb
        rw [indicator_of_mem hb, indicator_of_mem hb', mul_inv_rev, mul_smul, inv_smul_smul]
      · rw [indicator_of_notMem hb]
        exact zero_le
    rw [mul_assoc, ← ENNReal.mul_le_iff_le_inv hB0 hBt]
    calc l B * ∫⁻ a in K, F (a • y₀) ∂l = ∫⁻ _ in B, ∫⁻ a in K, F (a • y₀) ∂l ∂l := by
          rw [setLIntegral_const, mul_comm]
      _ ≤ ∫⁻ b in B, ∫⁻ a in B * K, F (b⁻¹ • a • y₀) ∂l ∂l :=
          setLIntegral_mono' hB.measurableSet h₂
      _ = ∫⁻ a in B * K, ∫⁻ b in B, F (b⁻¹ • a • y₀) ∂l ∂l :=
          lintegral_lintegral_swap hm.aemeasurable
      _ ≤ ∫⁻ _ in B * K, C * ∫⁻ y, F y ∂ν ∂l := setLIntegral_mono' hBK.measurableSet h₃
      _ = l (B * K) * C * ∫⁻ y, F y ∂ν := by rw [setLIntegral_const, mul_comm, mul_assoc]
  obtain ⟨C, hC, h⟩ := h₁
  -- the integral of `|F|` is at most a constant times the norm in `Lᵖ`
  let D : ℝ≥0∞ := ν univ ^ (1 / (1 : ℝ≥0∞).toReal - 1 / p.toReal)
  have hD : D ≠ ∞ := by
    refine ENNReal.rpow_ne_top_of_nonneg ?_ (measure_ne_top _ _)
    rcases eq_or_ne p ∞ with hp | hp
    · simp [hp]
    · have h₂ : (1 : ℝ) ≤ p.toReal := by
        simpa using ENNReal.toReal_mono hp (Fact.out : 1 ≤ p)
      simpa using inv_le_one_of_one_le₀ h₂
  refine ⟨(C * D).toReal, fun F => ?_⟩
  have hF := Lp.stronglyMeasurable F
  have h₂ : ∫⁻ a in K, ‖F (a • y₀)‖ₑ ∂l ≤ C * D * ‖F‖ₑ := by
    refine (h _ hF.enorm).trans ?_
    rw [mul_assoc]
    refine mul_le_mul_right ?_ C
    rw [← eLpNorm_one_eq_lintegral_enorm, Lp.enorm_def, mul_comm]
    exact eLpNorm_le_eLpNorm_mul_rpow_measure_univ Fact.out hF.aestronglyMeasurable
    all_goals try exact hF.aestronglyMeasurable
  have hm : AEStronglyMeasurable (fun a => F (a • y₀)) (l.restrict K) :=
    (hF.comp_measurable (continuous_id.smul continuous_const).measurable).aestronglyMeasurable
  have hfin : C * D * ‖F‖ₑ ≠ ∞ := ENNReal.mul_ne_top (ENNReal.mul_ne_top hC hD) enorm_ne_top
  refine ⟨⟨hm, h₂.trans_lt hfin.lt_top⟩, ?_⟩
  rw [integral_norm_eq_lintegral_enorm hm, ← toReal_enorm F, ← ENNReal.toReal_mul]
  exact ENNReal.toReal_mono hfin h₂

end MathlibExt.HomogeneousRepresentation
