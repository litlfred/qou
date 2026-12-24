import QOU.Transcendental.BraidsAndKnots.Flat2D.SR1Apply

/-!
# `Flat2D`, step 7 of 15: `sR2_apply`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 sR2_apply
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
@[simp] theorem sR2_apply (x : R) (v : ℝ × ℝ) : sR2 x v = v.2 • x := rfl

end QOU.KZ.Flat2D
