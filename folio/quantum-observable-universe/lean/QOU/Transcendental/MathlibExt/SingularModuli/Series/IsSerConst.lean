import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerCongr

/-!
# Power series with coefficients in a ring: `isSer_const`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_const`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem isSer_const {c : ℂ} (hc : c ∈ A) : IsSer A fun _ => c := by
  refine ⟨fun n => if n = 0 then c else 0, fun n => ?_, fun z _ => ?_⟩
  · by_cases hn : n = 0
    · simpa [hn] using hc
    · simp [hn, A.zero_mem]
  · simpa only [pow_zero, mul_one] using hasSum_ite 0 c z

end

end MathlibExt.SingularModuli
