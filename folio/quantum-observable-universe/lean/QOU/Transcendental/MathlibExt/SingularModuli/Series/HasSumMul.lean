import QOU.Transcendental.MathlibExt.SingularModuli.Series.IsSerSub

/-!
# Power series with coefficients in a ring: `hasSum_mul`

One step towards the integrality of singular moduli; see `SingularModuli.lean`.

Archimedean step: T2 `hasSum_mul`
-/

set_option autoImplicit false
open Filter Topology Finset

namespace MathlibExt.SingularModuli

noncomputable section

variable {A : Subring ℂ} {f g : ℂ → ℂ}

theorem hasSum_mul {a b : ℕ → ℂ} {z x y : ℂ} (h : HasSum (fun n => a n * z ^ n) x)
    (h' : HasSum (fun n => b n * z ^ n) y) :
    HasSum (fun n => (∑ p ∈ antidiagonal n, a p.1 * b p.2) * z ^ n) (x * y) := by
  have hs := h.summable.norm
  have hs' := h'.summable.norm
  have e : (fun n => (∑ p ∈ antidiagonal n, a p.1 * b p.2) * z ^ n) =
      fun n => ∑ p ∈ antidiagonal n, a p.1 * z ^ p.1 * (b p.2 * z ^ p.2) := by
    funext n
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun p hp => ?_
    rw [← mem_antidiagonal.1 hp, pow_add]; ring
  rw [e, ← h.tsum_eq, ← h'.tsum_eq, tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm hs hs']
  exact (summable_norm_sum_mul_antidiagonal_of_summable_norm hs hs').of_norm.hasSum

end

end MathlibExt.SingularModuli
