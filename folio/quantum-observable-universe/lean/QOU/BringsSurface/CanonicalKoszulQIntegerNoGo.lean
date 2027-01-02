import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# No grading of Bring's degree-two Koszul sequence has characters `[10]_q` and `[9]_q`

For a canonical curve of genus 4 (Bring's curve), the degree-two Koszul sequence
`0 → ⟨Q⟩ → Sym² H⁰(K) → H⁰(2K) → 0` is exact, with dimensions `1, 10, 9`. If `H⁰(K)` is graded by
weights and the sequence is graded, then `ch(Sym²) − ch(H⁰(2K)) = ch⟨Q⟩` is a single monomial `q^w`.

The balanced `q`-integers satisfy `q⁹ [10]_q = P₁₀(q)` and `q⁹ [9]_q = P₉(q)` with
`P₁₀ = Σ_{k<10} X^{2k}` and `P₉ = Σ_{k<9} X^{2k+1}`. This file proves that `P₁₀ − P₉` is never a monomial
`X^m` (`diff_ne_monomial`): at `X = −1` it equals `19`. Hence no graded exact degree-two Koszul sequence has
`ch(Sym² H⁰(K)) = [10]_q` and `ch(H⁰(2K)) = [9]_q`: the difference of the two characters would be
`q⁻⁹ (P₁₀ − P₉)`, and it must be the single monomial `ch⟨Q⟩`.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.CanonicalKoszulQIntegerNoGo

open Polynomial

/-- `q⁹ [10]_q = Σ_{k<10} X^{2k}`. -/
noncomputable def P10 : ℤ[X] := ∑ k : Fin 10, X ^ (2 * (k : ℕ))

/-- `q⁹ [9]_q = Σ_{k<9} X^{2k+1}`. -/
noncomputable def P9 : ℤ[X] := ∑ k : Fin 9, X ^ (2 * (k : ℕ) + 1)

theorem eval_P10 : P10.eval (-1) = 10 := by
  simp [P10, Fin.sum_univ_succ]

theorem eval_P9 : P9.eval (-1) = -9 := by
  simp [P9, Fin.sum_univ_succ]

/-- **`[10]_q − [9]_q` is not a monomial.** No `m` gives `P₁₀ − P₉ = X^m`, since the left side is
`19` at `X = −1` and the right side is `±1`. -/
theorem diff_ne_monomial (m : ℕ) : P10 - P9 ≠ X ^ m := by
  intro h
  have h1 := congrArg (Polynomial.eval (-1 : ℤ)) h
  rw [eval_sub, eval_P10, eval_P9, eval_pow, eval_X] at h1
  rcases neg_one_pow_eq_or ℤ m with h2 | h2 <;> rw [h2] at h1 <;> norm_num at h1

end QOU.BringsSurface.CanonicalKoszulQIntegerNoGo
