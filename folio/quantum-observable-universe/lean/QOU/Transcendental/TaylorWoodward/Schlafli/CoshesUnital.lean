/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianPair
import MathlibExt.SchlafliAlgebra
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics
import QOU.Transcendental.TaylorWoodward.VertexTriangle

set_option autoImplicit false

/-!
# Schläfli's formula for the volume as a Gaussian integral

`gvol y = 2 √gram * ∫ exp (-∑ cosh l_ij s_i s_j)` over the positive orthant of `ℝ⁴`. Its derivative in one edge is
half of the sum of the edge lengths times the derivatives of the exterior angles (`schlafli`).
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.OrthantGaussian

noncomputable section

namespace EdgeSpace

/-- the array `cosh l_ij` -/
def coshes (y : EdgeSpace) : Fin 4 → Fin 4 → ℝ :=
  ![![1, Real.cosh y.1, Real.cosh y.2.2.1, Real.cosh y.2.2.2.2.1], ![Real.cosh y.1, 1, Real.cosh y.2.2.2.1, Real.cosh y.2.2.2.2.2],
    ![Real.cosh y.2.2.1, Real.cosh y.2.2.2.1, 1, Real.cosh y.2.1], ![Real.cosh y.2.2.2.2.1, Real.cosh y.2.2.2.2.2, Real.cosh y.2.1, 1]]

/-- the volume, as a Gaussian integral over the cone of the tetrahedron -/
def gvol (y : EdgeSpace) : ℝ := 2 * √(gram y) * mass (coshes y)

theorem coshes_unital (y : EdgeSpace) : Unital (coshes y) := by
  refine ⟨fun i j => ?_, fun i => ?_, fun i j => ?_⟩
  · fin_cases i <;> fin_cases j <;> rfl
  · fin_cases i <;> rfl
  · fin_cases i <;> fin_cases j <;> simp only [coshes] <;> first | exact zero_le_one | exact (Real.cosh_pos _).le

end EdgeSpace

end

end QOU.TaylorWoodward
