/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.ChamberIntegralsQEq

/-!
# The points of the third side

Archimedean step: T3 `sideT_apply`
-/

set_option autoImplicit false

open Filter Topology Set ComplexConjugate MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

/-- The third side, from the first corner to the second. -/
noncomputable def sideT (u : ℝ) : Tri :=
  ⟨AffineMap.lineMap (corner ℝ 0) (corner ℝ 1) (projIcc 0 1 zero_le_one u : ℝ),
    (convex_stdSimplex ℝ (Fin 3)).lineMap_mem (corner_mem 0) (corner_mem 1)
        (projIcc 0 1 zero_le_one u).2⟩

theorem sideT_apply {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    (sideT u).1 0 = 1 - u ∧ (sideT u).1 2 = 0 := by
  simp [sideT, projIcc_of_mem zero_le_one hu, AffineMap.lineMap_apply, corner]
  ring

end RiemannSurfaceField
