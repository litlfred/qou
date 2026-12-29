import QOU.Transcendental.MathlibExt.MedianSum.Binom.DifferentiableAtRem

/-!
# The binomial series of `(1 - x)^p` and its remainder

`(1 - x)^p = Σ b_n x^n` with `b_n = (-p)(1-p)⋯(n-1-p) / n!`, for `|x| < 1`. The remainder after `ℓ`
terms is `O(|x|^ℓ)` on every set which stays away from `x = 1`, if `|p| ≤ ℓ`.

Archimedean step: T2 hasSum_rem
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem hasSum_rem (p : ℝ) (ℓ : ℕ) {x : ℂ} (hx : ‖x‖ < 1) :
    HasSum (fun n : ℕ => if ℓ ≤ n then bc p n * x ^ n else 0) (rem p ℓ x) := by
  have h1 : HasSum (fun n : ℕ => if n < ℓ then bc p n * x ^ n else 0)
      (∑ j ∈ Finset.range ℓ, bc p j * x ^ j) := by
    have h0 : ∑ j ∈ Finset.range ℓ, bc p j * x ^ j =
        ∑ j ∈ Finset.range ℓ, if j < ℓ then bc p j * x ^ j else 0 :=
      Finset.sum_congr rfl fun n hn => (if_pos (Finset.mem_range.1 hn)).symm
    rw [h0]
    exact hasSum_sum_of_ne_finset_zero fun n hn => if_neg (by simpa using hn)
  refine ((hasSum_bc p hx).sub h1).congr_fun fun n => ?_
  by_cases h : ℓ ≤ n
  · simp [h, h.not_gt]
  · simp [h, not_le.1 h]

end MathlibExt.MedianSum
