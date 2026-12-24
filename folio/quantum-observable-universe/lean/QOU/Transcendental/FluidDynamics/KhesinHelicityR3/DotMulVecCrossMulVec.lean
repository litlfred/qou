import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.MulVecCrossMulVec

/-!
# `KhesinHelicityR3`, step 12 of 25: `dot_mulVec_cross_mulVec`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 dot_mulVec_cross_mulVec
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

theorem dot_mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) ℝ) (c u v : E3) :
    c ⬝ᵥ ((M *ᵥ u) ⨯₃ (M *ᵥ v)) = (M.adjugate *ᵥ c) ⬝ᵥ (u ⨯₃ v) := by
  rw [mulVec_cross_mulVec, dotProduct_mulVec, vecMul_transpose]

end QOU.FluidDynamics.KhesinHelicityR3
