import QOU.Transcendental.Confinement.HeatBathVarianceLimit
import Mathlib.MeasureTheory.Measure.Haar.Unique

set_option autoImplicit false

/-!
# Observables that are odd under a relabelling of the links have mean zero

A permutation `π` of the links preserves product Haar measure. If the weight `W` is unchanged by it
and `F` changes sign, then `⟨F⟩ = 0` (`expect_eq_zero`). No regularity of `F` is needed.

Archimedean step: T3 `expect_eq_zero`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open MeasureTheory
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]

/-- **The mean of an odd observable is zero.** -/
theorem expect_eq_zero (π : Equiv.Perm E) (W F : (E → G) → ℝ)
    (hW : ∀ U, W (fun l => U (π l)) = W U) (hF : ∀ U, F (fun l => U (π l)) = -F U) :
    expect W F = 0 := by
  letI := borel (E → G); haveI : BorelSpace (E → G) := ⟨rfl⟩
  haveI : (linkHaar E G).IsHaarMeasure := inferInstanceAs ((Measure.haarMeasure ⊤).IsHaarMeasure)
  haveI : IsProbabilityMeasure (linkHaar E G) := ⟨Measure.haarMeasure_self (K₀ := ⊤)⟩
  let e : (E → G) ≃* (E → G) :=
    { toFun := fun U l => U (π l)
      invFun := fun U l => U (π.symm l)
      left_inv := fun U => funext fun l => congrArg U (π.apply_symm_apply l)
      right_inv := fun U => funext fun l => congrArg U (π.symm_apply_apply l)
      map_mul' := fun _ _ => rfl }
  have he : Continuous e := continuous_pi fun l => continuous_apply (π l)
  have he' : Continuous e.symm := continuous_pi fun l => continuous_apply (π.symm l)
  haveI := e.isHaarMeasure_map (linkHaar E G) he he'
  haveI : IsProbabilityMeasure ((linkHaar E G).map e) :=
    Measure.isProbabilityMeasure_map he.measurable.aemeasurable
  have hμ : (linkHaar E G).map e = linkHaar E G :=
    Measure.isHaarMeasure_eq_of_isProbabilityMeasure _ _
  let h : (E → G) ≃ₜ (E → G) := { e.toEquiv with continuous_toFun := he, continuous_invFun := he' }
  have h1 : ∫ U, W U * F U ∂(linkHaar E G) = -∫ U, W U * F U ∂(linkHaar E G) := by
    conv_lhs => rw [← hμ]
    refine (h.measurableEmbedding.integral_map (μ := linkHaar E G) fun U => W U * F U).trans ?_
    rw [← integral_neg]
    refine integral_congr_ae (Filter.Eventually.of_forall fun U => ?_)
    change W (fun l => U (π l)) * F (fun l => U (π l)) = -(W U * F U)
    rw [hW, hF, mul_neg]
  have h2 : ∫ U, W U * F U ∂(linkHaar E G) = 0 := by linarith
  change (∫ U, W U * F U ∂(linkHaar E G)) / _ = 0
  rw [h2, zero_div]

end QOU.Transcendental.Confinement.HeatBath
