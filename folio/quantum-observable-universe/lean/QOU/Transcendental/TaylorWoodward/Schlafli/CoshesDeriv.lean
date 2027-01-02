/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.Schlafli.CoshesUnital

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral: `coshes_deriv`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

/-- the derivative of the array along the first edge -/
def dcoshes (x : ℝ) : Fin 4 → Fin 4 → ℝ :=
  ![![0, Real.sinh x, 0, 0], ![Real.sinh x, 0, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]]

theorem coshes_deriv (y : EdgeSpace) (i j : Fin 4) (t : ℝ) :
    HasDerivAt (fun t => coshes (shift y t) i j) (dcoshes (y.1 + t) i j) t := by
  have c : HasDerivAt (fun t => Real.cosh (y.1 + t)) (Real.sinh (y.1 + t)) t := by
    have h := (Real.hasDerivAt_cosh (y.1 + t)).comp t ((hasDerivAt_id t).const_add y.1)
    rw [mul_one] at h
    exact h
  fin_cases i <;> fin_cases j <;> simp [coshes, dcoshes, shift, hasDerivAt_const, c]

end EdgeSpace

end

end QOU.TaylorWoodward
