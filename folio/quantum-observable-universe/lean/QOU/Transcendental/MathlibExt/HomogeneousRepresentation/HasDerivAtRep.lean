import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.IntegralSmulRepAeEq

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 9 of 19: `hasDerivAt_rep`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.hasDerivAt_rep`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal

variable {Y E : Type*} [MeasurableSpace Y] {ν : Measure Y} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (p ≠ ∞)]
variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [MeasurableSpace G] [BorelSpace G] [TopologicalSpace Y] [R1Space Y] [BorelSpace Y]
variable [SecondCountableTopology Y] [MulAction G Y] [ContinuousSMul G Y]
variable [SMulInvariantMeasure G Y ν]

/-- **Derivatives of functions are derivatives in `Lᵖ(Y)`.** Let `c` be a continuous curve in the
group. Suppose that for almost every `y` the function `t ↦ F(c(t)⁻¹ y)` has the derivative
`t ↦ F'(c(t)⁻¹ y)`, where `F` and `F'` are in `Lᵖ(Y)`. Then the curve `t ↦ π(c(t)) F` in `Lᵖ(Y)` has the
derivative `t ↦ π(c(t)) F'`. The space `Y` has finite measure, and `F'` need not be bounded. -/
theorem hasDerivAt_rep [CompleteSpace E] [IsFiniteMeasure ν] [ν.InnerRegularCompactLTTop]
    {c : ℝ → G} (hc : Continuous c) {F F' : Y → E} (hF : MemLp F p ν) (hF' : MemLp F' p ν)
    (h : ∀ᵐ y ∂ν, ∀ t, HasDerivAt (fun s => F ((c s)⁻¹ • y)) (F' ((c t)⁻¹ • y)) t) (t : ℝ) :
    HasDerivAt (fun s => rep G E ν p (c s) (hF.toLp F)) (rep G E ν p (c t) (hF'.toLp F')) t := by
  have hcont : Continuous fun s => rep G E ν p (c s) (hF'.toLp F') :=
    (continuous_rep (hF'.toLp F')).comp hc
  have hr (g : G) {f : Y → E} (hf : MemLp f p ν) :
      rep G E ν p g (hf.toLp f) =ᵐ[ν] fun y => f (g⁻¹ • y) :=
    (DomMulAct.smul_Lp_ae_eq _ _).trans
      ((measurePreserving_smul g⁻¹ ν).quasiMeasurePreserving.ae hf.coeFn_toLp)
  -- the representative of `F'` in `Lᵖ` may be replaced by `F'` along almost every orbit of the curve
  have hN : ∀ᵐ y ∂ν, ∀ᵐ s : ℝ, hF'.toLp F' ((c s)⁻¹ • y) = F' ((c s)⁻¹ • y) := by
    let N := toMeasurable ν {y | hF'.toLp F' y ≠ F' y}
    have hN0 : ν N = 0 := (measure_toMeasurable _).trans hF'.coeFn_toLp
    have hm : Measurable fun z : ℝ × Y => (c z.1)⁻¹ • z.2 :=
      ((hc.comp continuous_fst).inv.smul continuous_snd).measurable
    have h₁ : ∀ᵐ s : ℝ, ∀ᵐ y ∂ν, (c s)⁻¹ • y ∉ N := Filter.Eventually.of_forall fun s =>
      (measurePreserving_smul (c s)⁻¹ ν).quasiMeasurePreserving.ae (measure_eq_zero_iff_ae_notMem.mp hN0)
    have h₂ := (Measure.ae_ae_comm (p := fun s y => (c s)⁻¹ • y ∉ N)
      (hm (measurableSet_toMeasurable _ _).compl)).mp h₁
    filter_upwards [h₂] with y hy
    filter_upwards [hy] with s hs
    by_contra hne
    exact hs (subset_toMeasurable _ _ hne)
  -- the fundamental theorem of calculus in `Lᵖ`
  have hI {a b : ℝ} (hab : a ≤ b) : ∫ s in a..b, rep G E ν p (c s) (hF'.toLp F') =
      rep G E ν p (c b) (hF.toLp F) - rep G E ν p (c a) (hF.toLp F) := by
    have hi : Integrable (fun s => (1 : ℝ) • rep G E ν p (c s) (hF'.toLp F'))
        (volume.restrict (Ioc a b)) := by
      simpa only [one_smul] using ((hcont.integrableOn_Icc (a := a) (b := b)).mono_set Ioc_subset_Icc_self).integrable
    have h₁ := integral_smul_rep_ae_eq hc.measurable (integrable_const (1 : ℝ)) (hF'.toLp F') hi
    simp only [one_smul] at h₁
    rw [intervalIntegral.integral_of_le hab]
    refine Lp.ext ?_
    filter_upwards [h₁, h, hN, hr (c b) hF, hr (c a) hF,
      Lp.coeFn_sub (rep G E ν p (c b) (hF.toLp F)) (rep G E ν p (c a) (hF.toLp F))]
      with y ⟨h₂, h₃⟩ h₄ h₅ h₆ h₇ h₈
    have h₉ := ae_restrict_of_ae (s := Ioc a b) h₅
    rw [h₃, h₈, Pi.sub_apply, h₆, h₇, integral_congr_ae h₉, ← intervalIntegral.integral_of_le hab]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => h₄ s)
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le hab).mpr (h₂.congr h₉))
  have hI' (b : ℝ) : rep G E ν p (c b) (hF.toLp F) =
      (∫ s in (0 : ℝ)..b, rep G E ν p (c s) (hF'.toLp F')) + rep G E ν p (c 0) (hF.toLp F) := by
    rcases le_total 0 b with hb | hb
    · rw [hI hb, sub_add_cancel]
    · rw [intervalIntegral.integral_symm, hI hb, neg_sub, sub_add_cancel]
  rw [funext hI']
  exact (hcont.integral_hasStrictDerivAt 0 t).hasDerivAt.add_const _

end MathlibExt.HomogeneousRepresentation
