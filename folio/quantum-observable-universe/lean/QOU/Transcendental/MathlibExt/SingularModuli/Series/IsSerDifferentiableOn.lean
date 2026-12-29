import QOU.Transcendental.MathlibExt.SingularModuli.Series.HasFPowerSeriesOnBall

/-!
# Power series with coefficients in a ring: `IsSer.differentiableOn`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.differentiableOn`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.differentiableOn (hf : IsSer A f) : DifferentiableOn ℂ f (Metric.ball 0 1) := by
  obtain ⟨a, -, h⟩ := hf
  have := (hasFPowerSeriesOnBall h).differentiableOn
  refine this.mono fun z hz => ?_
  rw [Metric.mem_eball, edist_zero_right]
  rw [mem_ball_zero_iff] at hz
  simpa [enorm] using (by exact_mod_cast hz : ‖z‖₊ < 1)

end

end MathlibExt.SingularModuli
