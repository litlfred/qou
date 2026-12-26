/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatSlope.FlatSlopePos

set_option autoImplicit false

/-!
# The slope of the cosine at a flat tetrahedron: `slope_flat`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt TurningPoint

noncomputable section

namespace EdgeSpace

variable {y y₀ : EdgeSpace} {p q r : ℝ}

theorem slope_flat (F : Faces4 y) (g : gram y = 0) (S : Signs y p q r) : p * (-(q * r) * dx edgeCos y) = -flatSlope y := by
  obtain ⟨p2, q2, r2⟩ := S.sq
  have d0 := faceProd_posF F.dom
  have dc : DifferentiableAt ℝ edgeCos y := (contDiffAt_csF (n := 1) F.dom).differentiableAt (by norm_num)
  have h1 := (hasDerivAt_shift (f := edgeCos) (y := y) (s := 0) (by simpa using dc)).pow 2
  have df : DifferentiableAt ℝ (fun y : EdgeSpace => Real.sinh y.1 ^ 2 / faceProd y) y := by
    exact (((Real.contDiff_sinh.comp contDiff_fst).pow 2).contDiffAt.div (contDiff_dd (n := 1)).contDiffAt d0.ne').differentiableAt (by norm_num)
  have h2 := (((hasDerivAt_shift (f := fun y : EdgeSpace => Real.sinh y.1 ^ 2 / faceProd y) (y := y) (s := 0) (by simpa using df)).mul (gram_deriv y 0))).const_sub 1
  have ev : (fun s => edgeCos (shift y s)) ^ 2 =ᶠ[𝓝 0] fun s => 1 - ((fun s => Real.sinh (shift y s).1 ^ 2 / faceProd (shift y s)) * fun s => gram (shift y s)) s := by
    have : ∀ᶠ s in 𝓝 (0 : ℝ), shift y s ∈ faceDom := by
      have c : Continuous fun s : ℝ => shift y s := by unfold shift; fun_prop
      exact c.continuousAt.eventually_mem (isOpen_faceDom.mem_nhds (by simpa using F.dom))
    filter_upwards [this] with s hs
    have := gap_eq (faceProd_posF hs)
    simp only [Pi.pow_apply, Pi.mul_apply]
    rw [show edgeCos (shift y s) ^ 2 = 1 - (1 - edgeCos (shift y s) ^ 2) by ring, this]; ring
  have u := (h2.congr_of_eventuallyEq ev).unique h1
  have n23 : angleTop 0 (first23 y) = q * r * √(triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2) := by
    have := S.c23
    rwa [cos23, div_eq_iff (Real.sqrt_pos.2 (mul_pos F.t1 F.t0)).ne'] at this
  simp only [shift_zero, g, mul_zero, zero_add, add_zero, S.c01, n23] at u
  norm_num at u
  rw [flatSlope]
  set W := √(triDet y.2.1 y.2.2.1 y.2.2.2.2.1 * triDet y.2.1 y.2.2.2.1 y.2.2.2.2.2)
  have : p * dx edgeCos y = Real.sinh y.1 ^ 3 * (q * r * W) / faceProd y := by
    linear_combination (-1 / 2 : ℝ) * u
  have k : p * (-(q * r) * dx edgeCos y) = -(q * r) * (p * dx edgeCos y) := by ring
  rw [k, this]
  linear_combination -(Real.sinh y.1 ^ 3 * W / faceProd y) * (r * r * q2 + r2)

end EdgeSpace

end

end QOU.TaylorWoodward
