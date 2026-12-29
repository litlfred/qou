import QOU.Transcendental.MathlibExt.SingularModuli.ThetaInvariant.IsSerSerU

/-!
# The modular invariant in theta nullvalues: `IsSer.comp_neg`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.comp_neg`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open scoped Real

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ}

theorem IsSer.comp_neg {f : ℂ → ℂ} (hf : IsSer A f) : IsSer A fun z => f (-z) := by
  simpa using hf.comp (c := -1) (A.neg_mem A.one_mem) (by simp) one_pos

end

end MathlibExt.SingularModuli
