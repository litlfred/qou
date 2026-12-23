import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBOne

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `lift_smulV`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `lift_smulV`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- The action on vertices in `H³ ∪ ∂H³`. -/
noncomputable def smulV (g : SL2) : H3 ⊕ Option ℂ → H3 ⊕ Option ℂ := Sum.map (smulH g) (smulB g)

theorem lift_smulV (g : SL2) (x : H3 ⊕ Option ℂ) :
    ∃ r : ℝ, 0 < r ∧ lift (smulV g x) = r • hermAct (ent g) (lift x) := by
  cases x with
  | inl p => exact liftH_smulH g p
  | inr b => exact liftB_smulB g b

end QOU.HyperbolicVolume
