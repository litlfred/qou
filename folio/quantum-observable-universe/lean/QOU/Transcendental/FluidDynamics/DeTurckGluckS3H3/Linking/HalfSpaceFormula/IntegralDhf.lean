import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnHf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.IntegrableDhf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.IntegralDerivClosed

/-!
# The linking integral in hyperbolic 3-space: `integral_dhf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `integral_dhf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

section Curves

variable {a b : ℝ} {x y : ℝ → Fin 3 → ℝ} (hx : MathlibExt.GaussLinking.ClosedCurve a x) (hy : MathlibExt.GaussLinking.ClosedCurve b y)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, x s ≠ y t) (px : ∀ s, 0 < x s 2) (py : ∀ t, 0 < y t 2)

include hx hy hd px py

lemma integral_dhf : ∫ c, dhf (x c.1) (y c.2) (deriv x c.1) (deriv y c.2) ∂(volume.restrict (Ioc 0 a)).prod (volume.restrict (Ioc 0 b)) = 0 := by
  refine S3.integral_zero_fst (integrable_dhf hx hy hd px py) ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht hi
  replace ht := Ioc_subset_Icc_self ht
  refine integral_deriv_closed hx (F := fun s => hf (x s) (y t) (deriv y t)) ?_ ?_ (fun s hs h1 => ?_) hi
  · exact continuousOn_hf hx.cont continuousOn_const continuousOn_const (fun s hs => hd s hs t ht) (fun _ _ => px _) fun _ _ => py _
  · simp only [hx.closed]
  · exact hasDerivAt_hf h1 _ (hd s (Ioo_subset_Icc_self hs) t ht) (px s) (py t)

end Curves

end QOU.FluidDynamics.H3
