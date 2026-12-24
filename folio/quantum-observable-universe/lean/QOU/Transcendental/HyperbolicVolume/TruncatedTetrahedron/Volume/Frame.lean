import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVert
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVertFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.BfVertVert
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.CoordAPos
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.CoshLSelf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.CoshLSymm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame.VnormPos

/-!
# A tetrahedron with given angles

`face x i` are four unit vectors with the scalar products `x`, the cosines of the dihedral angles,
and `vert x i` are the four vertices. The formulas are the ones for the hyperbolic triangle in which
the plane of the fourth vertex cuts the first three faces.

The other steps are in the modules of `Frame/`, one theorem in each.

Archimedean step: T3 coshL_sq_sub_one
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

/-- The square of the hyperbolic sine of an edge length. -/
theorem coshL_sq_sub_one (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) {i j : Fin 4} (hij : i ≠ j) :
    coshL x i j ^ 2 - 1 = -gdet x * (1 - x (ev i j) ^ 2) / (gcof x i i * gcof x j j) := by
  have hN : ∀ i, vnorm x i ^ 2 = gcof x i i * gdet x := fun i =>
    Real.sq_sqrt (mul_nonneg_of_nonpos_of_nonpos (h i).le hD.le)
  have hi := (h i).ne
  have hj := (h j).ne
  have hd := hD.ne
  have hJ := gcof_jacobi x hij
  rw [coshL, div_pow, mul_pow (vnorm x i), hN, hN]
  field_simp
  linear_combination -hJ

end QOU.HyperbolicVolume.TruncatedTetrahedron
