import QOU.Transcendental.Zeta.WeilPositivity.DifferentiableRiemannXi

/-!
# `WeilPositivity`, step 1b: `zeroMult` and `zeroMult_eq_zero`

Split from `QOU.Transcendental.Zeta.WeilPositivity` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).

Archimedean step: T3 zeroMult_eq_zero
-/

namespace QOU.Transcendental.Zeta.Weil

/-- The analytic vanishing multiplicity of the entire function `ξ` at `ρ`
(`AnalyticAt ℂ riemannXi ρ` witnessed by `differentiable_riemannXi.analyticAt ρ`). -/
noncomputable def zeroMult (ρ : ℂ) : ℕ :=
  have _h : AnalyticAt ℂ riemannXi ρ := differentiable_riemannXi.analyticAt ρ
  analyticOrderNatAt riemannXi ρ

theorem zeroMult_eq_zero {ρ : ℂ} (h : riemannXi ρ ≠ 0) : zeroMult ρ = 0 := by
  have ha : AnalyticAt ℂ riemannXi ρ := differentiable_riemannXi.analyticAt ρ
  rw [zeroMult, analyticOrderNatAt, (ha.analyticOrderAt_eq_zero).mpr h]
  rfl

end QOU.Transcendental.Zeta.Weil
