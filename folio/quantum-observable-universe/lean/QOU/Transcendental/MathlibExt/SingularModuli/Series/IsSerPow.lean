import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerMul

/-!
# Power series with coefficients in a ring: `IsSer.pow`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.pow`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.pow (hf : IsSer A f) (n : ℕ) : IsSer A fun z => f z ^ n := by
  induction n with
  | zero => simpa using isSer_const A.one_mem
  | succ n ih => simpa only [pow_succ] using ih.mul hf

end

end MathlibExt.SingularModuli
