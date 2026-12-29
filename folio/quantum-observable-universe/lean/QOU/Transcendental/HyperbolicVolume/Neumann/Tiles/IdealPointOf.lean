import QOU.BraidsAndKnots.NeumannFrames.IdealOf
import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealCoord
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBSome
import QOU.Transcendental.HyperbolicVolume.Moebius.SmulBNone

/-!
# The ideal point of a vector

Archimedean step: T1 smulB_idealOf
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- **The action on ideal points** is the action on vectors. -/
theorem smulB_idealOf (g : SL2) {u : Fin 2 → ℂ} (hu : u ≠ 0) : smulB g (idealOf u) = idealOf (act (toSL2C g) u) := by
  have e1 : act (toSL2C g) u 1 = e10 (ent g) * u 0 + e11 (ent g) * u 1 := rfl
  have e0 : act (toSL2C g) u 0 = e00 (ent g) * u 0 + e01 (ent g) * u 1 := rfl
  by_cases h : u 1 = 0
  · have h0 : u 0 ≠ 0 := fun h0 => hu (funext fun i => by fin_cases i; exacts [h0, h])
    rw [show idealOf u = none from if_pos h, smulB_none]
    unfold idealOf
    rw [e0, e1, h, mul_zero, mul_zero, add_zero, add_zero]
    simp only [mul_eq_zero, h0, or_false, mul_div_mul_right _ _ h0]
  · rw [show idealOf u = some (u 0 / u 1) from if_neg h, smulB_some]
    unfold idealOf
    have e : e10 (ent g) * (u 0 / u 1) + e11 (ent g) = act (toSL2C g) u 1 / u 1 := by rw [e1]; field_simp
    have e' : e00 (ent g) * (u 0 / u 1) + e01 (ent g) = act (toSL2C g) u 0 / u 1 := by rw [e0]; field_simp
    rw [e, e']
    simp only [div_eq_zero_iff, h, or_false, div_div_div_cancel_right₀ h]

end QOU.HyperbolicVolume.Neumann
