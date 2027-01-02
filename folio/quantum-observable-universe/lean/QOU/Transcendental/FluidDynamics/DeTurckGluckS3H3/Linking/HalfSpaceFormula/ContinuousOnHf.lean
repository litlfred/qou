import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnHRefl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnHr

/-!
# The linking integral in hyperbolic 3-space: `continuousOn_hf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `continuousOn_hf`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.H3

section Cont

variable {P : Type*} [TopologicalSpace P] {S : Set P} {x y a b : P → Fin 3 → ℝ}

variable (hx : ContinuousOn x S) (hy : ContinuousOn y S) (hb : ContinuousOn b S) (h : ∀ q ∈ S, x q ≠ y q) (h1 : ∀ q ∈ S, 0 < x q 2)
  (h2 : ∀ q ∈ S, 0 < y q 2)

include hx hy hb h h1 h2

lemma continuousOn_hf : ContinuousOn (fun q => hf (x q) (y q) (b q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  have hb' := fun i => (continuous_apply i).comp_continuousOn hb
  have r := continuousOn_hr hx hy
  have R := continuousOn_hR hx hy
  refine ((R.add (continuousOn_const.mul (hx' 2))).div ((r.mul R).mul ((R.add (hx' 2)).add (hy' 2))) fun q hq => ?_).mul
    ((((hy' 0).sub (hx' 0)).mul (hb' 1)).sub (((hy' 1).sub (hx' 1)).mul (hb' 0)))
  have p := hR_pos (h1 q hq) (h2 q hq)
  exact (mul_pos (mul_pos (hr_pos (h q hq)) p) (add_pos (add_pos p (h1 q hq)) (h2 q hq))).ne'

end Cont

end QOU.FluidDynamics.H3
