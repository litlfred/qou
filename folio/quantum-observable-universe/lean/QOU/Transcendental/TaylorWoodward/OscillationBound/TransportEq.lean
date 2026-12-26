/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.CoefficientBounds

set_option autoImplicit false

/-!
# OscillationBound: `transport_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace}

/-- the oscillating approximate solution with phase function `Φ` -/
def osc (Φ : EdgeSpace → ℝ) (h : ℝ) (y : EdgeSpace) : ℝ :=
  waveAmp y * Real.cos (Φ y / (2 * h) + Real.pi / 4)

/-- `waveAmp ^ 2 * sin θ` is constant -/
theorem transport_eq {y : EdgeSpace} (hy : y ∈ edgeDom) :
    2 * dx waveAmp y * Real.sin (edgeAngle y) + waveAmp y * dx edgeAngle y * Real.cos (edgeAngle y) = 0 := by
  have ps := sn_pos hy
  have d1 := hasDerivAt_shift (f := edgeAngle) (y := y) (s := 0)
    (by simpa using (contDiffAt_th (n := 1) hy).differentiableAt (by norm_num))
  have d2 := hasDerivAt_shift (f := waveAmp) (y := y) (s := 0)
    (by simpa using (contDiffAt_amp (n := 1) hy).differentiableAt (by norm_num))
  have p1 : Real.sin (edgeAngle (shift y 0)) ≠ 0 := by rw [shift_zero, sin_th]; exact ps.ne'
  have p2 : √(Real.sin (edgeAngle (shift y 0))) ≠ 0 := by
    rw [shift_zero, sin_th]; exact (Real.sqrt_pos.2 ps).ne'
  have d3 := (d1.sin.sqrt p1).inv p2
  have e : (fun s => (√(Real.sin (edgeAngle (shift y s))))⁻¹) = fun s => waveAmp (shift y s) := by
    funext s; simp only [waveAmp, sin_th]
  have d4 := d3.congr_of_eventuallyEq (f₁ := fun s => waveAmp (shift y s)) (.of_forall fun s => (congrFun e s).symm)
  have d5 := d2.unique d4
  simp only [shift_zero] at d5
  have q : √(Real.sin (edgeAngle y)) ^ 2 = Real.sin (edgeAngle y) := Real.sq_sqrt (by rw [sin_th]; exact ps.le)
  have q0 : √(Real.sin (edgeAngle y)) ≠ 0 := by simpa using p2
  have q1 : waveAmp y = (√(Real.sin (edgeAngle y)))⁻¹ := by rw [sin_th]; rfl
  rw [d5, q1, q]
  have q2 : Real.sin (edgeAngle y) ≠ 0 := by simpa using p1
  field_simp
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
