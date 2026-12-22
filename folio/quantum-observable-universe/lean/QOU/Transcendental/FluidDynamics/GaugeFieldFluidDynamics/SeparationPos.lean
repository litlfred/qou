import QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics.SolutionEnergyDecay

/-!
# `GaugeFieldFluidDynamics`, step 4 of 5: `separation_pos`

Split from `QOU.Transcendental.FluidDynamics.GaugeFieldFluidDynamics` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 separation_pos
-/

namespace QOU.GaugeFieldFluidDynamics

/-- d(t)² > 0 for t < T*. -/
theorem separation_pos (dyn : AntiParallelDynamics) (t : ℝ)
    (ht : t < dyn.blowupTime) (_ht0 : 0 ≤ t) :
    dyn.separation_sq t > 0 := by
  -- separation_sq t = d₀² - Γ*t/π, blowupTime = π*d₀²/Γ
  -- t < blowupTime means d₀² - Γ*t/π > 0
  have hd := dyn.d₀_pos
  have hΓ := dyn.circ_pos
  have hπ := Real.pi_pos
  -- separation_sq t is defined as d₀² - Γ*t/π
  -- We need it > 0, i.e. d₀² > Γ*t/π, i.e. π*d₀² > Γ*t
  -- From ht: t < π*d₀²/Γ, so Γ*t < π*d₀² (multiply by Γ > 0)
  -- Therefore d₀² - Γ*t/π > 0.
  -- Direct approach: use blowupTime - t > 0 and linearity.
  have hbt := blowup_time_pos dyn
  have hdiff : dyn.blowupTime - t > 0 := by linarith
  -- separation_sq t = d₀² - Γ*t/π = (π*d₀² - Γ*t)/π
  -- blowupTime = π*d₀²/Γ, so π*d₀² = Γ*blowupTime
  -- separation_sq t = (Γ*blowupTime - Γ*t)/π = Γ*(blowupTime - t)/π
  -- All factors positive.
  -- Direct: separation_sq t = d₀² - Γ*t/π.
  -- We show separation_sq t * π > 0, then conclude separation_sq t > 0.
  have hd := dyn.d₀_pos
  suffices hsuff : dyn.separation_sq t * Real.pi > 0 by
    by_contra h; push_neg at h; nlinarith
  -- separation_sq t * π = d₀²*π - Γ*t  (by definition + field_simp)
  have hexpand : dyn.separation_sq t * Real.pi =
      dyn.d₀ ^ 2 * Real.pi - dyn.circulation * t := by
    unfold AntiParallelDynamics.separation_sq
    field_simp
  rw [hexpand]
  -- Now show d₀²*π - Γ*t > 0, i.e. Γ*t < d₀²*π
  unfold AntiParallelDynamics.blowupTime at ht
  -- ht : t < Real.pi * dyn.d₀ ^ 2 / dyn.circulation
  nlinarith [mul_lt_mul_of_pos_right ht hΓ,
             div_mul_cancel₀ (Real.pi * dyn.d₀ ^ 2) (ne_of_gt hΓ)]

end QOU.GaugeFieldFluidDynamics
