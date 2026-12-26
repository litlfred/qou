import QOU.Transcendental.HyperbolicVolume.Isometry.DistConjH

/-!
# The isometries of H³: `smulH_Dm'`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `smulH_Dm'`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem smulH_Dm' (l : ℂ) (hl : l ≠ 0) (p : H3) :
    smulH (Dm l hl) p = ⟨l ^ 2 * p.z, ‖l‖ ^ 2 * p.t, mul_pos (pow_pos (norm_pos_iff.2 hl) 2) p.pos⟩ := by
  rw [smulH_Dm]; rfl

end QOU.HyperbolicVolume
