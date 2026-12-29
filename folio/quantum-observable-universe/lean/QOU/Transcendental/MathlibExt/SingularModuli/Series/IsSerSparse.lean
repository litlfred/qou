import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerId

/-!
# Power series with coefficients in a ring: `isSer_sparse`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `isSer_sparse`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem isSer_sparse {e : ℕ → ℕ} (he : Function.Injective e) :
    IsSer A fun z => ∑' n, z ^ e n := by
  refine ⟨Function.extend e 1 0, fun m => ?_, fun z hz => ?_⟩
  · by_cases hm : ∃ n, e n = m
    · obtain ⟨n, rfl⟩ := hm
      rw [he.extend_apply]; exact A.one_mem
    · rw [Function.extend_apply' _ _ _ hm]; exact A.zero_mem
  · have hs : Summable fun n => z ^ e n :=
      (summable_geometric_of_norm_lt_one hz).comp_injective he
    refine (he.hasSum_iff fun m hm => ?_).1 ?_
    · rw [Function.extend_apply' _ _ _ hm]; exact zero_mul _
    · refine hs.hasSum.congr_fun fun n => ?_
      simp only [Function.comp_apply]
      rw [he.extend_apply, Pi.one_apply, one_mul]

end

end MathlibExt.SingularModuli
