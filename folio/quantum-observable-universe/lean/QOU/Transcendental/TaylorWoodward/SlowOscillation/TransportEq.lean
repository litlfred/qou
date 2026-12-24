/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.SlowOscillation.OuterBound

set_option autoImplicit false

/-!
# Recurrences with slowly varying coefficients: the oscillating solution and its error: `transport_eq`
-/

namespace MathlibExt.SlowOscillation

open Topology Filter Set MathlibExt

noncomputable section

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P] {U K : Set (ℝ × P)} {c Φ g : ℝ × P → ℝ} {y : ℝ × P}

/-- `waveAmp ^ 2 * sin θ` is constant -/
theorem transport_eq (hc : ContDiffAt ℝ 1 c y) (h : c y ^ 2 < 1) :
    2 * dx (waveAmp c) y * Real.sin (arcAngle c y) + waveAmp c y * dx (arcAngle c) y * Real.cos (arcAngle c y) = 0 := by
  have ps := sne_pos h
  have d1 := hasDerivAt_shift (f := arcAngle c) (y := y) (s := 0)
    (by simpa using (contDiffAt_ang (n := 1) hc h).differentiableAt (by norm_num))
  have d2 := hasDerivAt_shift (f := waveAmp c) (y := y) (s := 0)
    (by simpa using (contDiffAt_amp (n := 1) hc h).differentiableAt (by norm_num))
  have p1 : Real.sin (arcAngle c (shift y 0)) ≠ 0 := by rw [shift_zero, sin_ang]; exact ps.ne'
  have p2 : √(Real.sin (arcAngle c (shift y 0))) ≠ 0 := by
    rw [shift_zero, sin_ang]; exact (Real.sqrt_pos.2 ps).ne'
  have d3 := (d1.sin.sqrt p1).inv p2
  have e : (fun s => (√(Real.sin (arcAngle c (shift y s))))⁻¹) = fun s => waveAmp c (shift y s) := by
    funext s; simp only [waveAmp, sin_ang]
  have d4 := d3.congr_of_eventuallyEq (f₁ := fun s => waveAmp c (shift y s)) (.of_forall fun s => (congrFun e s).symm)
  have d5 := d2.unique d4
  simp only [shift_zero] at d5
  have q : √(Real.sin (arcAngle c y)) ^ 2 = Real.sin (arcAngle c y) := Real.sq_sqrt (by rw [sin_ang]; exact ps.le)
  have q0 : √(Real.sin (arcAngle c y)) ≠ 0 := by simpa using p2
  have q1 : waveAmp c y = (√(Real.sin (arcAngle c y)))⁻¹ := by rw [sin_ang]; rfl
  rw [d5, q1, q]
  have q2 : Real.sin (arcAngle c y) ≠ 0 := by simpa using p1
  field_simp
  ring

end

end MathlibExt.SlowOscillation
