import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerNeg

/-!
# Power series with coefficients in a ring: `IsSer.sub`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.sub`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.sub (hf : IsSer A f) (hg : IsSer A g) : IsSer A fun z => f z - g z := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg

end

end MathlibExt.SingularModuli
