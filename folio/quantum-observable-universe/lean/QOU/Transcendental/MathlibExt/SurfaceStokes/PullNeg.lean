import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDeriv

/-!
# The pulled back form in the opposite direction

A 1-form is linear in the tangent vector.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 pull_neg
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "I" => Icc (0 : ℝ) 1

variable {α : OneForm E A}

/-- The component in the direction `-u`. -/
theorem pull_neg {S : ℝ × ℝ → E} (u : ℝ × ℝ) {s t : ℝ} :
    pull α S (-u) s t = -pull α S u s t := by
  rw [pull, map_neg]
  exact map_neg (toCLM (α (S (s, t)))) _

end SurfaceStokes
