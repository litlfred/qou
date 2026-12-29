import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerConst

/-!
# Power series with coefficients in a ring: `IsSer.add`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.add`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.add (hf : IsSer A f) (hg : IsSer A g) : IsSer A fun z => f z + g z := by
  obtain ⟨a, ha, h⟩ := hf
  obtain ⟨b, hb, h'⟩ := hg
  exact ⟨fun n => a n + b n, fun n => A.add_mem (ha n) (hb n), fun z hz => by
    simpa only [add_mul] using (h z hz).add (h' z hz)⟩

end

end MathlibExt.SingularModuli
