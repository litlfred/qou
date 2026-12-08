import QOU.Transcendental.BraidsAndKnots.Flat2D.SR2Apply

/-!
# `Flat2D`, step 8 of 15: `form_eq`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 form_eq
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem form_eq (fa fb : ℝ × ℝ → R) : form fa fb = ⇑sR1 ∘ fa + ⇑sR2 ∘ fb := by
  funext p; ext <;> simp

end QOU.KZ.Flat2D
