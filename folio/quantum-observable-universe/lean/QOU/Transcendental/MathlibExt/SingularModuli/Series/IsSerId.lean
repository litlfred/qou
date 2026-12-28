import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerComp

/-!
# Power series with coefficients in a ring: `isSer_id`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_id`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem isSer_id : IsSer A fun z => z := by
  refine ⟨fun n => if n = 1 then 1 else 0, fun n => ?_, fun z _ => ?_⟩
  · dsimp only
    split
    · exact A.one_mem
    · exact A.zero_mem
  · simpa only [pow_one, one_mul] using hasSum_ite 1 1 z

end

end MathlibExt.SingularModuli
