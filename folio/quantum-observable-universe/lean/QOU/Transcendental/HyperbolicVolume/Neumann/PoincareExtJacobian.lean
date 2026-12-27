import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffSmul

/-!
# The Jacobian determinant of an element of `SL(2, ℂ)` on `ℍ³`

Archimedean step: T1 hasFDerivAt_poincareExt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Core.QuaternionPoincare (SL2C)

/-- **The Jacobian determinant of an element of `SL(2, ℂ)`.** -/
theorem hasFDerivAt_poincareExt (g : SL2C) : ∀ p ∈ upperHalfSpace,
    ∃ L : (Fin 3 → ℝ) →L[ℝ] (Fin 3 → ℝ), HasFDerivAt (poincareExt g) L p ∧ L.det * p 2 ^ 3 = poincareExt g p 2 ^ 3 := fun p hp =>
  ⟨_, ((contDiffAt_poincareExt g p hp).1.differentiableAt (by simp)).hasFDerivAt, (contDiffAt_poincareExt g p hp).2⟩

end QOU.HyperbolicVolume.Neumann
