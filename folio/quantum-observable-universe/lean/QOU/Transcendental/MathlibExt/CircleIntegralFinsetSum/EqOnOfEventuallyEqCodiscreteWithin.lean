import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.DivisorSupportFiniteOfSubset
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum

/-! Chain step of `QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum`: `eqOn_of_eventuallyEq_codiscreteWithin`. Statement and proof unchanged. -/

open scoped Real
open MeasureTheory Filter Set Topology MeromorphicOn
namespace CircleIntegralFinsetSum
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
section IdentityTheorem

/-- Analytic functions agreeing codiscretely on a preconnected set agree on it. -/
theorem eqOn_of_eventuallyEq_codiscreteWithin {f g : ℂ → ℂ} {U : Set ℂ}
    (hf : AnalyticOnNhd ℂ f U) (hg : AnalyticOnNhd ℂ g U) (hU : IsPreconnected U)
    [NeBot (codiscreteWithin U)]
    (h : f =ᶠ[codiscreteWithin U] g) : EqOn f g U := by
  rcases hf.eqOn_or_eventually_ne_of_preconnected hg hU with h' | h'
  · exact h'
  · exact absurd (eventually_false_iff_eq_bot.mp ((h.and h').mono fun _ hx => hx.2 hx.1))
      (NeBot.ne inferInstance)

end IdentityTheorem
end CircleIntegralFinsetSum
