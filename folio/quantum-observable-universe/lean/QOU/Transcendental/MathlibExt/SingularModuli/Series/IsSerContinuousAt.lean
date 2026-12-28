import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerDifferentiableOn

/-!
# Power series with coefficients in a ring: `IsSer.continuousAt`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.continuousAt`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.continuousAt (hf : IsSer A f) : ContinuousAt f 0 :=
  (hf.differentiableOn.differentiableAt (Metric.ball_mem_nhds _ one_pos)).continuousAt

end

end MathlibExt.SingularModuli
