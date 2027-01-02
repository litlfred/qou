import QOU.Transcendental.MathlibExt.SingularModuli.Series.HasSumMul

/-!
# Power series with coefficients in a ring: `IsSer.mul`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.mul`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.mul (hf : IsSer A f) (hg : IsSer A g) : IsSer A fun z => f z * g z := by
  obtain ⟨a, ha, h⟩ := hf
  obtain ⟨b, hb, h'⟩ := hg
  exact ⟨_, fun n => A.sum_mem fun p _ => A.mul_mem (ha p.1) (hb p.2), fun z hz =>
    hasSum_mul (h z hz) (h' z hz)⟩

end

end MathlibExt.SingularModuli
