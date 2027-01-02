import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

namespace QOU.BraidsAndKnots.WeakDoublet

/-- At `q = 1` the braiding is the flip on `V ⊗ V` with `dim V = n`. Its `+1` eigenspace has
dimension `s`, its `-1` eigenspace dimension `r`; they span (`s + r = n²`) and the flip has trace
`n` (`s - r = n`). Then `2 r = n (n - 1)`, i.e. `r = C(n,2)`. -/
theorem flip_antisymmetric_rank (n s r : ℕ) (hspan : s + r = n ^ 2)
    (htr : (s : ℤ) - r = n) : 2 * (r : ℤ) = n * (n - 1) := by
  have h : (s : ℤ) + r = (n : ℤ) ^ 2 := by exact_mod_cast hspan
  linear_combination h - htr

/-- Flat family: if the antisymmetric rank is constant in `q` (flatness, hypothesis `hflat`),
equal at `q = 1` to the flip's `C(n,2)`, and the categorical rank is `1`
(axiom W2: `Λ²V ≅ 1`), then `n = 2`. -/
theorem flat_antisymmetric_rank_one_forces_dim_two {ι : Type*} (rk : ι → ℕ) (q₀ q₁ : ι)
    (hflat : rk q₁ = rk q₀) (hrank : rk q₁ = 1)
    (n s : ℕ) (hspan : s + rk q₀ = n ^ 2) (htr : (s : ℤ) - rk q₀ = n) : n = 2 := by
  have h := flip_antisymmetric_rank n s (rk q₀) hspan htr
  have h1 : rk q₀ = 1 := hflat ▸ hrank
  rw [h1] at h
  push_cast at h
  have h2 : ((n : ℤ) - 2) * ((n : ℤ) + 1) = 0 := by linear_combination -h
  rcases mul_eq_zero.mp h2 with h3 | h3
  · omega
  · omega

end QOU.BraidsAndKnots.WeakDoublet
