import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.TorusLinkT2nConway — the plain knot facts of `T(2,n)`

Canonical Lean for content block `prop:torus-link-t2n-genus`, the knot-theoretic side of
`conj:higgs-t28`. `T(2,n)` is the closure of the two-strand braid `σ₁ⁿ`.

* `swap_pow_eq_one_iff` — the permutation of `σ₁ⁿ` is trivial exactly when `n` is even, so
  `T(2,n)` has two components for even `n` and one for odd `n`;
* `seifert_euler_char` — Seifert's algorithm on the closed braid `σ₁ⁿ` has `2` circles and
  `n` bands, so `χ = 2 − n`; with `μ = 2` components at `n = 2k` its genus is `k − 1`;
* `conway` — the Conway skein recursion `∇ₙ₊₂ = z ∇ₙ₊₁ + ∇ₙ`, `∇₀ = 0`, `∇₁ = 1`, over `ℤ[z]`;
* `conway_monic_natDegree` — `∇ₙ₊₁` is monic of degree `n`;
* `conway_eight` — `∇(T(2,8)) = z⁷ + 6z⁵ + 10z³ + 4z`.

The step from `deg ∇ = 2k − 1` to "every Seifert surface of `T(2,2k)` has genus `≥ k − 1`" is
the classical bound `deg ∇_L ≤ 2g(S) + μ − 1` from the Seifert-matrix formula for `∇`; it is
cited in the content block, not formalised here.

-- Ref: [leitner2026] quantum-observable-universe/knots-particles-confinement/torus-link-t2n-genus.md
-/

namespace QOU.Observations.TorusLinkT2nConway

open Polynomial

/-- **Components.** The permutation of `σ₁ⁿ ∈ B₂` is the identity of `S₂` iff `n` is even. -/
theorem swap_pow_eq_one_iff (n : ℕ) :
    (Equiv.swap (0 : Fin 2) 1) ^ n = 1 ↔ Even n := by
  rcases Nat.even_or_odd n with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · rw [← two_mul, pow_mul, sq, Equiv.swap_mul_self, one_pow]
    exact iff_of_true rfl (even_two_mul k)
  · rw [pow_succ, pow_mul, sq, Equiv.swap_mul_self, one_pow, one_mul]
    constructor
    · intro hs
      have h0 := congrArg (fun f : Equiv.Perm (Fin 2) => f 0) hs
      simp at h0
    · intro he
      exact absurd he (Nat.not_even_iff_odd.mpr ⟨k, rfl⟩)

/-- **Seifert's algorithm on the closed 2-braid `σ₁ⁿ`:** `2` Seifert circles, `n` bands, so the
surface has Euler characteristic `2 − n`; for `n = 2k` with `μ = 2` boundary components,
`χ = 2 − 2g − μ` gives `g = k − 1`. -/
theorem seifert_euler_char (k : ℕ) :
    (2 : ℤ) - (2 * k : ℕ) = 2 - 2 * ((k : ℤ) - 1) - 2 := by
  push_cast; ring

/-- The Conway polynomial of `T(2,n)` from the skein relation
`∇(T(2,n+2)) − ∇(T(2,n)) = z ∇(T(2,n+1))`, with `T(2,0)` the two-component unlink and `T(2,1)`
the unknot. -/
noncomputable def conway : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => X * conway (n + 1) + conway n

theorem conway_succ_succ (n : ℕ) : conway (n + 2) = X * conway (n + 1) + conway n := rfl

/-- **Degree.** `∇(T(2,n+1))` is monic of degree `n`. -/
theorem conway_monic_natDegree (n : ℕ) :
    (conway (n + 1)).Monic ∧ (conway (n + 1)).natDegree = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => exact ⟨by simp [conway], by simp [conway]⟩
    | 1, _ => exact ⟨by simp [conway], by simp [conway]⟩
    | m + 2, ih =>
      obtain ⟨hm1, hd1⟩ := ih (m + 1) (by omega)
      obtain ⟨hm0, hd0⟩ := ih m (by omega)
      have hXm : (X * conway (m + 2)).Monic := monic_X.mul hm1
      have hXd : (X * conway (m + 2)).natDegree = m + 2 := by
        rw [natDegree_mul monic_X.ne_zero hm1.ne_zero, natDegree_X, hd1]; ring
      have hlt : (conway (m + 1)).degree < (X * conway (m + 2)).degree := by
        rw [degree_eq_natDegree hm0.ne_zero, degree_eq_natDegree hXm.ne_zero, hd0, hXd]
        exact_mod_cast (by omega : m < m + 2)
      refine ⟨?_, ?_⟩
      · rw [conway_succ_succ]; exact hXm.add_of_left hlt
      · rw [conway_succ_succ, natDegree_add_eq_left_of_degree_lt hlt, hXd]

/-- **`T(2,2k)` has a Conway polynomial of degree `2k − 1`, leading coefficient `1`.** -/
theorem conway_even (k : ℕ) :
    (conway (2 * k + 2)).Monic ∧ (conway (2 * k + 2)).natDegree = 2 * k + 1 :=
  conway_monic_natDegree (2 * k + 1)

/-- **`∇(T(2,8)) = z⁷ + 6z⁵ + 10z³ + 4z`.** -/
theorem conway_eight : conway 8 = X ^ 7 + 6 * X ^ 5 + 10 * X ^ 3 + 4 * X := by
  simp only [conway]
  ring

/-- **`T(2,8)`:** two components, degree-`7` monic Conway polynomial, and the Seifert surface of
the closed braid has `χ = −6` and genus `3`. -/
theorem t28_facts :
    (Equiv.swap (0 : Fin 2) 1) ^ 8 = 1 ∧ (conway 8).Monic ∧ (conway 8).natDegree = 7 ∧
      (2 : ℤ) - 8 = 2 - 2 * 3 - 2 :=
  ⟨(swap_pow_eq_one_iff 8).2 (by decide), (conway_even 3).1, (conway_even 3).2, by norm_num⟩

end QOU.Observations.TorusLinkT2nConway
