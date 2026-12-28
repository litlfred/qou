import QOU.Transcendental.HyperbolicVolume.Neumann.Link.AxisAngle
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftEventually

/-!
# `exists_half`

Archimedean step: T1 exists_half
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem exists_half (w : ℂ) : ∃ u : Circle, (u : ℂ) ^ 2 * ‖w‖ = w := by
  refine ⟨Circle.exp (Complex.arg w / 2), ?_⟩
  rw [Circle.coe_exp, ← Complex.exp_nat_mul, mul_comm]
  refine Eq.trans ?_ (Complex.norm_mul_exp_arg_mul_I w)
  congr 2; push_cast; ring

end QOU.HyperbolicVolume.Neumann
