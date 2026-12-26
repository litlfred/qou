import QOU.Transcendental.HyperbolicVolume.Cusped.Horofunction
import QOU.Transcendental.HyperbolicVolume.Moebius

/-!
# The distance of `H³` in the hyperboloid model

Archimedean step: T3 Bf_hypVec
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- `⟨p, q⟩ = cosh d(p, q)` for unit vectors. -/
theorem Bf_hypVec (p q : H3) : Bf (hypVec p) (hypVec q) = Real.cosh (dist p q) := by
  rw [cosh_dist_eq_Bf, hypVec, hypVec, Bf_smul]
  have := p.pos; have := q.pos
  field_simp

end QOU.HyperbolicVolume
