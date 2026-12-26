import QOU.Transcendental.Zeta.WeilPositivity.ZeroMultEqZero
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# The multiplicity as a divisor

Step of Weil's criterion, `QOU.Transcendental.Zeta.WeilPositivity.RhIffWeilPositivity`.

Archimedean step: T3 zeroDivisor_riemannXi
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.Weil

open Set

/-- The multiplicity is the divisor of `ξ`. -/
theorem zeroDivisor_riemannXi (ρ : ℂ) :
    ExponentOfConvergence.zeroDivisor riemannXi ρ = zeroMult ρ := by
  have ha : AnalyticOnNhd ℂ riemannXi univ := fun z _ => differentiable_riemannXi.analyticAt z
  rw [ExponentOfConvergence.zeroDivisor, MeromorphicOn.divisor_apply ha.meromorphicOn (mem_univ ρ),
    (ha ρ trivial).meromorphicOrderAt_eq, zeroMult, analyticOrderNatAt]
  cases analyticOrderAt riemannXi ρ with
  | top => simp
  | coe n => rfl

end QOU.Transcendental.Zeta.Weil
