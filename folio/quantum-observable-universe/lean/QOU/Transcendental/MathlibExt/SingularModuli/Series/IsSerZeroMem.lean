import QOU.Transcendental.MathlibExt.SingularModuli.Series.CoeffZero

/-!
# Power series with coefficients in a ring: `IsSer.zero_mem`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.zero_mem`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.zero_mem (h : IsSer A f) : f 0 ∈ A := by
  obtain ⟨a, ha, h⟩ := h
  exact coeff_zero (h 0 (by simp)) ▸ ha 0

end

end MathlibExt.SingularModuli
