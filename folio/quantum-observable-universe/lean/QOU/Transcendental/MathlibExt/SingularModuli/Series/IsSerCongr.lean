import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerZeroMem

/-!
# Power series with coefficients in a ring: `IsSer.congr`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.congr`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.congr (h : IsSer A f) (e : ∀ z, ‖z‖ < 1 → f z = g z) : IsSer A g := by
  obtain ⟨a, ha, h⟩ := h
  exact ⟨a, ha, fun z hz => e z hz ▸ h z hz⟩

end

end MathlibExt.SingularModuli
