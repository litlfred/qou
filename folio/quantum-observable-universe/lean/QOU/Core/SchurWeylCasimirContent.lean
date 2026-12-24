import Mathlib.Tactic

/-!
# QOU.Core.SchurWeylCasimirContent — Casimir of `gl_N` / `su_N` in terms of the content sum

For a partition `λ` with rows `λ₀ ≥ λ₁ ≥ …` (row `i` zero-indexed) and `n = Σ λᵢ`:

* `contentSum` of a row `i` of length `a`: `Σ_{j<a} (j − i) = a(a−1)/2 − i a`;
* quadratic Casimir of `gl_N` on the irreducible of highest weight `λ`:
  `Σᵢ λᵢ (λᵢ + N − 1 − 2 i)`  (standard; Jimbo, Reshetikhin; Fulton–Harris §15 for `gl_N`);
* theorem `casimir_eq_two_content_add`:  `Casimir_gl(λ) = 2·c(λ) + N·n`;
* theorem `casimir_su_four`: `N·Casimir_su(λ) = N·Casimir_gl(λ) − n²`, so for `N = 4`:
  `4·C_su4 = 8·c(λ) + 16 n − n²`.

Since the Casimir of the vector representation is `N` (case `λ = (1)`), the identity says
`Casimir(λ) − n·Casimir(V) = 2 c(λ)`: the twist `q^{Cas(λ) − n Cas(V)}` on the `λ`-isotypic part of
`V^{⊗n}` is the Hecke full twist `q^{2c(λ)}` (`QOU.Core.FramingGrading`). The identity is the
`q`-free exponent bookkeeping: the quantum statement (the ribbon twist of `U_q(gl_N)` acts on `V_λ`
by `q^{Cas(λ)}`) is the standard theory, not proved here. Generic: integers only.
-/

namespace QOU.Core.SchurWeylCasimirContent

open Finset

/-- Content sum of row `i` (zero-indexed) of length `a`. -/
def rowContent (i a : ℕ) : ℤ := ∑ j ∈ range a, ((j : ℤ) - i)

/-- Content sum `c(λ)` of the partition with `r` rows `lam 0, …, lam (r-1)`. -/
def content (lam : ℕ → ℕ) (r : ℕ) : ℤ := ∑ i ∈ range r, rowContent i (lam i)

/-- `gl_N` Casimir on highest weight `lam`. -/
def casGl (N : ℤ) (lam : ℕ → ℕ) (r : ℕ) : ℤ :=
  ∑ i ∈ range r, (lam i : ℤ) * ((lam i : ℤ) + N - 1 - 2 * i)

def size (lam : ℕ → ℕ) (r : ℕ) : ℤ := ∑ i ∈ range r, (lam i : ℤ)

theorem rowContent_two (i a : ℕ) : 2 * rowContent i a = (a : ℤ) * ((a : ℤ) - 1 - 2 * i) := by
  unfold rowContent
  induction a with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, mul_add, ih]; push_cast; ring

theorem casimir_eq_two_content_add (N : ℤ) (lam : ℕ → ℕ) (r : ℕ) :
    casGl N lam r = 2 * content lam r + N * size lam r := by
  unfold casGl content size
  rw [mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  rw [rowContent_two]; ring

/-- Casimir of the vector representation `λ = (1)` is `N`. -/
theorem casGl_vector (N : ℤ) : casGl N (fun i => if i = 0 then 1 else 0) 1 = N := by
  simp [casGl]

/-- Twist exponent: `Cas(λ) − n·Cas(V) = 2 c(λ)`. -/
theorem casimir_sub_vector (N : ℤ) (lam : ℕ → ℕ) (r : ℕ) :
    casGl N lam r - size lam r * N = 2 * content lam r := by
  rw [casimir_eq_two_content_add]; ring

/-- `su_N` Casimir times `N`: `N·Cas_su = N·Cas_gl − n²`. -/
def casSuTimesN (N : ℤ) (lam : ℕ → ℕ) (r : ℕ) : ℤ := N * casGl N lam r - size lam r ^ 2

theorem casimir_su_four (lam : ℕ → ℕ) (r : ℕ) :
    casSuTimesN 4 lam r = 8 * content lam r + 16 * size lam r - size lam r ^ 2 := by
  unfold casSuTimesN
  rw [casimir_eq_two_content_add]; ring

end QOU.Core.SchurWeylCasimirContent
