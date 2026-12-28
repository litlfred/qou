import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerAdd

/-!
# Power series with coefficients in a ring: `IsSer.neg`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.neg`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem IsSer.neg (hf : IsSer A f) : IsSer A fun z => -f z := by
  obtain ⟨a, ha, h⟩ := hf
  exact ⟨fun n => -a n, fun n => A.neg_mem (ha n), fun z hz => by
    simpa only [neg_mul] using (h z hz).neg⟩

end

end MathlibExt.SingularModuli
