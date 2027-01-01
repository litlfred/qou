import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceForm
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnHRefl
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula.ContinuousOnHr

/-!
# The linking integral in hyperbolic 3-space: `continuousOn_dhf`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.HalfSpaceFormula`.

Archimedean step: T2 `continuousOn_dhf`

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

lemma continuousOn_dhf (ha : ContinuousOn a S) : ContinuousOn (fun q => dhf (x q) (y q) (a q) (b q)) S := by
  have hx' := fun i => (continuous_apply i).comp_continuousOn hx
  have hy' := fun i => (continuous_apply i).comp_continuousOn hy
  have ha' := fun i => (continuous_apply i).comp_continuousOn ha
  have hb' := fun i => (continuous_apply i).comp_continuousOn hb
  have r := continuousOn_hr hx hy
  have R := continuousOn_hR hx hy
  have n1 : ∀ q ∈ S, hr (x q) (y q) ≠ 0 := fun q hq => (hr_pos (h q hq)).ne'
  have n2 : ∀ q ∈ S, hR (x q) (y q) ≠ 0 := fun q hq => (hR_pos (h1 q hq) (h2 q hq)).ne'
  have n3 : ∀ q ∈ S, hr (x q) (y q) * hR (x q) (y q) * (hR (x q) (y q) + x q 2 + y q 2) ≠ 0 := fun q hq => by
    have p := hR_pos (h1 q hq) (h2 q hq)
    exact (mul_pos (mul_pos (hr_pos (h q hq)) p) (add_pos (add_pos p (h1 q hq)) (h2 q hq))).ne'
  have k := (((hx' 0).sub (hy' 0)).mul (ha' 0)).add (((hx' 1).sub (hy' 1)).mul (ha' 1))
  have r' := (k.add (((hx' 2).sub (hy' 2)).mul (ha' 2))).div r n1
  have R' := (k.add (((hx' 2).add (hy' 2)).mul (ha' 2))).div R n2
  have s := (R.add (hx' 2)).add (hy' 2)
  have m := (r.mul R).mul s
  have t := R.add ((continuousOn_const (c := (2 : ℝ))).mul (hx' 2))
  exact ((((((R'.add ((continuousOn_const (c := (2 : ℝ))).mul (ha' 2))).mul m).sub (t.mul (((r'.mul R).add (r.mul R')).mul s |>.add
    ((r.mul R).mul (R'.add (ha' 2)))))).div (m.pow 2) fun q hq => pow_ne_zero 2 (n3 q hq)).mul
      (((hy' 0).sub (hx' 0)).mul (hb' 1) |>.sub (((hy' 1).sub (hx' 1)).mul (hb' 0))))).add
    ((t.div m n3).mul (((ha' 1).mul (hb' 0)).sub ((ha' 0).mul (hb' 1))))

end Cont

end QOU.FluidDynamics.H3
