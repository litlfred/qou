import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise.Defs

/-!
# The truncated tetrahedron as a sum of signed cones: `apex_swap`

A step of `Pointwise.lean`.

Archimedean step: T3 apex_swap
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {K : Fin 4 → ℝ × ℂ × ℝ} {s : Fin 4 → Fin 4 → ℝ} {q : ℝ × ℂ × ℝ} {y : Fin 4 → ℝ}

theorem apex_swap (p : H3) (a b c : Pt) : apex K s q p a c b = -apex K s q p a b c := by
  have e : ![q, pts K s a, pts K s c, pts K s b] =
      ![q, pts K s a, pts K s b, pts K s c] ∘ Equiv.swap 2 3 := by
    funext i; fin_cases i <;> rfl
  simp only [apex, e, coneSign_swap _ (show (2 : Fin 4) ≠ 3 by decide)]

end QOU.HyperbolicVolume.TruncatedTetrahedron
