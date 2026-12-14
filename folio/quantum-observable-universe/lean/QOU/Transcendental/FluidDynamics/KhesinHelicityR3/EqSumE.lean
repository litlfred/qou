import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.FderivDotApply

/-!
# `KhesinHelicityR3`, step 3 of 25: `eq_sum_e`

Split from `QOU.Transcendental.FluidDynamics.KhesinHelicityR3` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KhesinHelicityR3.lean`.

Archimedean step: T1 eq_sum_e
-/

open Matrix
namespace QOU.FluidDynamics.KhesinHelicityR3

/-- The standard basis vector `eᵢ`. -/
abbrev e (i : Fin 3) : E3 := Pi.single i 1

theorem eq_sum_e (w : E3) : w = ∑ k, w k • e k := by
  ext j; fin_cases j <;> simp [e, Pi.single_apply]

end QOU.FluidDynamics.KhesinHelicityR3
