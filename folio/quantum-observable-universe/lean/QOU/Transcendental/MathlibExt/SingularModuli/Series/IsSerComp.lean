import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerProd

/-!
# Power series with coefficients in a ring: `IsSer.comp`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `IsSer.comp`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

/-- Substitution of `c z ^ k` with `c` in the ring, of norm one, and `k > 0`. -/
theorem IsSer.comp (hf : IsSer A f) {c : ℂ} (hc : c ∈ A) (hc1 : ‖c‖ = 1) {k : ℕ} (hk : 0 < k) :
    IsSer A fun z => f (c * z ^ k) := by
  obtain ⟨a, ha, h⟩ := hf
  refine ⟨Function.extend (fun n => k * n) (fun n => a n * c ^ n) 0, fun m => ?_, fun z hz => ?_⟩
  · have hi : Function.Injective fun n => k * n := fun a b h => Nat.eq_of_mul_eq_mul_left hk h
    by_cases hm : ∃ n, k * n = m
    · obtain ⟨n, rfl⟩ := hm
      rw [hi.extend_apply (fun n => a n * c ^ n) 0 n]
      exact A.mul_mem (ha n) (A.pow_mem hc n)
    · rw [Function.extend_apply' _ _ _ hm]; exact A.zero_mem
  · have hi : Function.Injective fun n => k * n := fun a b h => Nat.eq_of_mul_eq_mul_left hk h
    have h1 := h (c * z ^ k) (by
      rw [norm_mul, hc1, one_mul, norm_pow]; exact pow_lt_one₀ (norm_nonneg _) hz hk.ne')
    refine (hi.hasSum_iff fun m hm => ?_).1 ?_
    · rw [Function.extend_apply' _ _ _ hm]; exact zero_mul _
    · refine h1.congr_fun fun n => ?_
      simp only [Function.comp_apply]
      rw [hi.extend_apply (fun n => a n * c ^ n) 0 n, mul_pow, pow_mul]; ring

end

end MathlibExt.SingularModuli
