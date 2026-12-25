import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# The action on ideal points is transitive

Archimedean step: T3 exists_smulB_none
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- `SL₂(ℂ)` moves `∞` to every ideal point. -/
theorem exists_smulB_none (b : Option ℂ) : ∃ g : SL2, smulB g none = b := by
  cases b with
  | none => exact ⟨1, smulB_one _⟩
  | some z =>
    refine ⟨mkSL z (-1) 1 0 (by ring), ?_⟩
    rw [smulB_none, ent_mkSL, e10_ofE, e00_ofE, if_neg one_ne_zero, div_one]

end QOU.HyperbolicVolume
