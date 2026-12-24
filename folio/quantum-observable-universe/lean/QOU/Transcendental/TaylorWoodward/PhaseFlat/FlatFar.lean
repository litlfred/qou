/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseFlat.Thin

set_option autoImplicit false

/-!
# The phase at a flat tetrahedron: `flat_far`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

variable {y : EdgeSpace}

theorem flat_far {f a c : ℝ} (t : 0 < triDet f a c) :
    Tendsto (fun x => edgeAngle (first23 (x, f, a, a, c, c))) (𝓝[>] 0) (𝓝 Real.pi) := by
  have d : ∀ x, faceProd (first23 (x, f, a, a, c, c)) = triDet f a c ^ 2 := fun x => by
    unfold faceProd triDet first23 swap12 swap23 swap02; ring
  have n : ∀ x, angleTop 0 (first23 (x, f, a, a, c, c)) = (Real.cosh f ^ 2 - 1) * (Real.cosh x - 1) - triDet f a c := fun x => by
    simp only [angleTop, angleNum, triDet, first23, swap12, swap23, swap02, Real.cosh_zero]; ring
  rw [← Real.arccos_neg_one]
  refine (Real.continuous_arccos.tendsto _).comp ?_
  have c0 : Tendsto (fun x => Real.cosh x) (𝓝[>] 0) (𝓝 1) := by
    simpa using (Real.continuous_cosh.tendsto 0).mono_left nhdsWithin_le_nhds
  have : Tendsto (fun x => ((Real.cosh f ^ 2 - 1) * (Real.cosh x - 1) - triDet f a c) / triDet f a c) (𝓝[>] 0) (𝓝 (-1)) := by
    have k := (((c0.sub_const 1).const_mul (Real.cosh f ^ 2 - 1)).sub_const (triDet f a c)).div_const (triDet f a c)
    rw [sub_self, mul_zero, zero_sub, neg_div, div_self t.ne'] at k
    exact k
  refine this.congr fun x => ?_
  rw [edgeCos, n, d, Real.sqrt_sq t.le]

end EdgeSpace

end

end QOU.TaylorWoodward
