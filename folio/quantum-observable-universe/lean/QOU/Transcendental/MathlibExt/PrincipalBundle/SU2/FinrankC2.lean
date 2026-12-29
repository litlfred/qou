import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `ℂ²` has real dimension 4

Archimedean step: T3 SU2Sphere.finrank_c2
-/

set_option autoImplicit false

namespace SU2Sphere

local notation "ℂ²" => EuclideanSpace ℂ (Fin 2)

theorem finrank_c2 : Module.finrank ℝ (EuclideanSpace ℂ (Fin 2)) = 3 + 1 := by
  rw [← Module.finrank_mul_finrank ℝ ℂ ℂ², finrank_euclideanSpace, Complex.finrank_real_complex]
  simp

instance : Fact (Module.finrank ℝ ℂ² = 3 + 1) := ⟨finrank_c2⟩

end SU2Sphere
