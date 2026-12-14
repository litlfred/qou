import QOU.Transcendental.BraidsAndKnots.Flat2D.FormEq

/-!
# `Flat2D`, step 9 of 15: `clm_decomp`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 clm_decomp
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
theorem clm_decomp (L : ℝ × ℝ →L[ℝ] R) (a : ℝ × ℝ) :
    L a = a.1 • L (1, 0) + a.2 • L (0, 1) := by
  rw [← map_smul, ← map_smul, ← map_add]
  congr 1
  ext <;> simp

end QOU.KZ.Flat2D
