import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.IsLiftOfExp

/-!
# The linear relations of the lifts from logarithms

Archimedean step: T3 defect_liftOfLogs
-/

set_option autoImplicit false

namespace ExtendedBloch

open Complex

/-- The 5-tuple of lifts from logarithms of `x`, `1 - x`, `y`, `1 - y`, `x - y`. -/
noncomputable def liftOfLogs (x y α β γ δ ε : ℂ) : Fin 5 → ℂ × ℂ × ℂ :=
  ![(five x y 0, α, -β), (five x y 1, γ, -δ), (five x y 2, γ - α, -(ε - α)), (five x y 3, γ + β - α - δ, -(ε - α - δ)),
    (five x y 4, β - δ, -(ε - δ))]

theorem defect_liftOfLogs (x y α β γ δ ε : ℂ) : defect (liftOfLogs x y α β γ δ ε) = 0 := by
  funext i
  fin_cases i <;> simp [defect, liftOfLogs] <;> ring

end ExtendedBloch
