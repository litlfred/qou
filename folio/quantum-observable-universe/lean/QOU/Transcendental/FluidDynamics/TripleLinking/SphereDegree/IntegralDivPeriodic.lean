import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree.IsPerPDer

/-!
# The degree of maps of the 3-torus into the 3-sphere: `integral_div_periodic`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegree`.

Archimedean step: T2 `integral_div_periodic`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The integral of the divergence of a periodic field is zero. -/
lemma integral_div_periodic {W : Fin 3 → E3 → ℝ} (hW : ∀ i, ContDiff ℝ 1 (W i)) (hp : ∀ i, IsPer (W i)) :
    ∫ x in Icc (0 : E3) 1, ∑ i, pDer (W i) i x = 0 := by
  have hc : Continuous fun x => ∑ i, pDer (W i) i x :=
    continuous_finset_sum _ fun i _ => ((hW i).continuous_fderiv one_ne_zero).clm_apply continuous_const
  have := integral_divergence_of_hasFDerivAt_off_countable' (0 : E3) 1 (zero_le_one) W (fun i x => fderiv ℝ (W i) x) ∅
    countable_empty (fun i => (hW i).continuous.continuousOn)
    (fun x _ i => ((hW i).differentiable one_ne_zero x).hasFDerivAt) (hc.continuousOn.integrableOn_compact isCompact_Icc)
  refine this.trans (Finset.sum_eq_zero fun i _ => sub_eq_zero.2 ?_)
  refine integral_congr_ae (Filter.Eventually.of_forall fun y => ?_)
  show W i (i.insertNth ((1 : E3) i) y) = W i (i.insertNth ((0 : E3) i) y)
  rw [← hp i (i.insertNth ((0 : E3) i) y) i]
  congr 1
  ext j
  refine Fin.succAboveCases i ?_ (fun k => ?_) j
  · simp
  · simp [Fin.succAbove_ne]

end QOU.TripleLinking
