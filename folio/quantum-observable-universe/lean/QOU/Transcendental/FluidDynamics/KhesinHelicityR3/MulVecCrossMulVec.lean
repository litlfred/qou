import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.DetJac

/-!
# `KhesinHelicityR3`, step 11 of 25: `mulVec_cross_mulVec`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 mulVec_cross_mulVec
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- The cofactor identity `(M u) × (M v) = adj(M)ᵀ (u × v)`. -/
theorem mulVec_cross_mulVec (M : Matrix (Fin 3) (Fin 3) ℝ) (u v : E3) :
    (M *ᵥ u) ⨯₃ (M *ᵥ v) = M.adjugateᵀ *ᵥ (u ⨯₃ v) := by
  ext i; fin_cases i <;>
    simp [cross_apply, mulVec, dotProduct, Fin.sum_univ_three, adjugate_fin_three] <;> ring

end QOU.FluidDynamics.KhesinHelicityR3
