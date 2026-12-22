import QOU.Transcendental.MathlibExt.ArgumentPrinciple.ResidueLogDerivEqOrder
import QOU.Transcendental.MathlibExt.ArgumentPrinciple

/-!
# `ArgumentPrinciple`, step 6 of 9: `circleIntegrable_sum_simple_poles`

Split from `QOU.Transcendental.MathlibExt.ArgumentPrinciple` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 circleIntegrable_sum_simple_poles
-/

open Filter Topology Complex

namespace ArgumentPrinciple

/-- **Integrability of a Finset of simple poles on the bounding circle (sorry-free).**
For radii-free simple poles `Σ_{u∈T} a u·(z-u)⁻¹` with every `u ∈ T` interior to the
disc `B(c,R)`, the integrand is continuous on the bounding circle `C(c,R)` (no `u` lies
on it), hence circle-integrable. -/
lemma circleIntegrable_sum_simple_poles {c : ℂ} {R : ℝ} (hR : 0 ≤ R) (T : Finset ℂ)
    (a : ℂ → ℂ) (hT : ∀ u ∈ T, u ∈ Metric.ball c R) :
    CircleIntegrable (fun z => ∑ u ∈ T, a u * (z - u)⁻¹) c R := by
  apply ContinuousOn.circleIntegrable hR
  apply continuousOn_finset_sum
  intro u hu
  apply continuousOn_const.mul
  apply ContinuousOn.inv₀ (continuousOn_id.sub continuousOn_const)
  intro z hz
  have hne : z ≠ u := by
    intro h
    have hzc : dist z c = R := by simpa using hz
    have huc : dist u c < R := hT u hu
    rw [h] at hzc
    exact absurd hzc (by linarith)
  exact sub_ne_zero.mpr hne

end ArgumentPrinciple
