import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Rank-naturality of the fibre braiding (condition (N), q-free)

`RankNaturality n s r` is the hypothesis that, on the fibre
`τV ⊗ τV` of dimension `n²`, the two spectral channels of the braiding have ranks `s`
(symmetric) and `r` (antisymmetric) agreeing with those of a symmetry on an `n`-dimensional
space: they span (`s + r = n²`) and the signed count is `n` (`s - r = n`).
No parameter `q` appears.  It is not derived here and fails for some braidings; for the crossing of two
fundamental strands of a quantum observable universe it is proved in `thm:channel-ranks`.
-/

namespace QOU.BraidsAndKnots.WeakDoublet

/-- Rank-naturality (N): channel ranks of the fibre braiding match those of a symmetry. -/
class RankNaturality (n s r : ℕ) : Prop where
  span : s + r = n ^ 2
  signed : (s : ℤ) - r = n

/-- Under (N) the antisymmetric rank is `C(n,2)`. -/
theorem RankNaturality.antisym_rank {n s r : ℕ} (h : RankNaturality n s r) :
    2 * (r : ℤ) = n * (n - 1) := by
  have hs : (s : ℤ) + r = (n : ℤ) ^ 2 := by exact_mod_cast h.span
  linear_combination hs - h.signed

/-- Under (N), antisymmetric rank 1 (axiom W2) forces fibre dimension 2. -/
theorem RankNaturality.dim_eq_two {n s : ℕ} (h : RankNaturality n s 1) : n = 2 := by
  have h1 := h.antisym_rank
  push_cast at h1
  have h2 : ((n : ℤ) - 2) * ((n : ℤ) + 1) = 0 := by linear_combination -h1
  rcases mul_eq_zero.mp h2 with h3 | h3 <;> omega

/-- Under (N) with antisymmetric rank 1, the symmetric channel has rank 3, so
`dim 𝔤 = n² - 1 = 3`. -/
theorem RankNaturality.sym_rank_three {n s : ℕ} (h : RankNaturality n s 1) : s = 3 := by
  have hn := h.dim_eq_two
  have := h.span
  subst hn
  omega

/-- The two-dimensional fibre with ranks `(3, 1)` satisfies (N): the condition is consistent. -/
instance : RankNaturality 2 3 1 := ⟨by norm_num, by norm_num⟩

/-- The explicit three-dimensional fibre model (symmetric rank 8, antisymmetric rank 1, so the
signed count is 7 ≠ 3) violates (N): the model is excluded exactly by the extra hypothesis. -/
theorem not_rankNaturality_n3_model : ¬ RankNaturality 3 8 1 := by
  intro h
  have := h.signed
  norm_num at this

end QOU.BraidsAndKnots.WeakDoublet
