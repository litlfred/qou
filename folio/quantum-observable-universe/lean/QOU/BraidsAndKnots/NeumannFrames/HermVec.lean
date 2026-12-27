import Mathlib.Data.Complex.Basic
import Mathlib.Data.Fin.VecNotation

/-!
# The Hermitian matrix of a point
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

/-- A point of the closed upper half space as a vector of the hyperboloid model. -/
noncomputable def hermVec (p : Fin 3 → ℝ) : ℝ × ℂ × ℝ := (p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2, ⟨p 0, p 1⟩, 1)

end QOU.HyperbolicVolume.Neumann
