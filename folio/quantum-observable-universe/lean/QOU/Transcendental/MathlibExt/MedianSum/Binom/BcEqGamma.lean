import QOU.Transcendental.MathlibExt.MedianSum.Binom.BcBound

/-!
# The binomial series of `(1 - x)^p` and its remainder: `bc_eq_Gamma`

A step of `Binom`.

Archimedean step: T2 bc_eq_Gamma
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem bc_eq_Gamma {p : ℝ} (hp : ∀ n : ℕ, p ≠ n) (n : ℕ) :
    bc p n * n.factorial * Gamma (-p) = Gamma (n - p) := by
  have h0 : ∀ n : ℕ, (∏ i ∈ Finset.range n, ((i : ℂ) - p)) * Gamma (-p) = Gamma (n - p) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have h1 : (n : ℂ) - p ≠ 0 := sub_ne_zero.2 fun h => hp n (by exact_mod_cast h.symm)
      rw [Finset.prod_range_succ, mul_right_comm, ih, mul_comm, ← Gamma_add_one _ h1]
      congr 1; push_cast; ring
  rw [← h0 n, bc, div_mul_cancel₀ _ (by exact_mod_cast n.factorial_ne_zero)]

end MathlibExt.MedianSum
